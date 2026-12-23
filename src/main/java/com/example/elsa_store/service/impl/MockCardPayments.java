package com.example.elsa_store.service.impl;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Locale;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.PageRequest;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.support.TransactionTemplate;

import com.example.elsa_store.constant.OrderStatus;
import com.example.elsa_store.constant.PaymentStatus;
import com.example.elsa_store.entity.Order;
import com.example.elsa_store.entity.Payment;
import com.example.elsa_store.repository.OrderRepository;
import com.example.elsa_store.repository.PaymentRepository;
import com.example.elsa_store.service.OrderNotificationService;
import com.example.elsa_store.service.OrderService;

import lombok.extern.slf4j.Slf4j;

/**
 * Thanh toán bằng <b>thẻ giả lập</b> (demo): trừ tiền qua ngân hàng mô phỏng ngay sau khi đặt đơn.
 *
 * <ol>
 *   <li>Đơn đã lưu (hàng đã giữ) trong giao dịch đặt đơn. Ghi lần thanh toán "chờ thanh toán" và commit trước khi gọi
 *       ngân hàng — ứng dụng có tắt giữa chừng vẫn còn bản ghi để tra cứu.</li>
 *   <li>Gọi ngân hàng <b>ngoài</b> giao dịch (không giữ khoá CSDL trong lúc chờ). Không kết nối được thì gửi lại (yêu cầu
 *       chắc chắn chưa tới ngân hàng); mã tham chiếu là mã giao dịch nên gửi lại không trừ tiền hai lần.</li>
 *   <li>Duyệt → đơn đã trả và tự xác nhận. Từ chối → huỷ đơn: trả hàng về kho, hoàn xu đã dùng, ghi lý do. Quá thời gian
 *       chờ / ngân hàng lỗi → <b>không</b> kết luận: đơn và hàng vẫn giữ, {@link #reconcile} tra cứu lại sau.</li>
 * </ol>
 */
@Slf4j
@Component
public class MockCardPayments {

    public static final String METHOD_MOCK = "MOCK";
    static final String DECLINED = "Thanh toán thẻ không thành công: ";
    /** Không kết nối được ngân hàng thì gửi lại tối đa chừng này lần. */
    static final int MAX_CONNECT_RETRIES = 2;

    private final PaymentRepository paymentRepository;
    private final OrderRepository orderRepository;
    private final OrderService orderService;
    private final OrderTimeline timeline;
    private final OrderNotificationService notifications;
    private final MockBankClient bank;
    private final TransactionTemplate tx;
    private final long readTimeoutMs;

    public MockCardPayments(
            PaymentRepository paymentRepository,
            OrderRepository orderRepository,
            OrderService orderService,
            OrderTimeline timeline,
            OrderNotificationService notifications,
            MockBankClient bank,
            PlatformTransactionManager transactionManager,
            @Value("${app.mock-bank.read-timeout-ms:3000}") long readTimeoutMs) {
        this.paymentRepository = paymentRepository;
        this.orderRepository = orderRepository;
        this.orderService = orderService;
        this.timeline = timeline;
        this.notifications = notifications;
        this.bank = bank;
        this.tx = new TransactionTemplate(transactionManager);
        this.readTimeoutMs = readTimeoutMs;
    }

    /** Trừ tiền cho một đơn thẻ giả lập vừa đặt (gọi sau khi giao dịch đặt đơn đã commit). */
    public void charge(Long orderId, String scenario) {
        Long paymentId = tx.execute(s -> start(orderId, scenario));
        if (paymentId == null) {
            return;
        }
        Payment payment = paymentRepository.findById(paymentId).orElseThrow();
        long amount = Math.round(payment.getAmount() == null ? 0 : payment.getAmount());
        MockBankClient.Result result = null;
        for (int attempt = 1; attempt <= MAX_CONNECT_RETRIES + 1; attempt++) {
            result = bank.charge(payment.getTransactionCode(), amount, payment.getScenario());
            if (result.kind() != MockBankClient.Kind.NOT_REACHED || attempt > MAX_CONNECT_RETRIES) {
                break;
            }
            sleep(300L * attempt);
        }
        MockBankClient.Result outcome = result;
        tx.executeWithoutResult(s -> apply(paymentId, outcome));
    }

    /** Ghi lần thanh toán "chờ"; null khi đơn không cần trừ tiền nữa (đã trả / đã huỷ / đã gửi ngân hàng). */
    private Long start(Long orderId, String scenario) {
        Order order = orderRepository.findByIdForUpdate(orderId).orElse(null);
        if (order == null
                || !METHOD_MOCK.equals(order.getPaymentMethod())
                || order.getStatus() == OrderStatus.DA_HUY
                || order.getPaymentStatus() == PaymentStatus.DA_THANH_TOAN) {
            return null;
        }
        boolean sent = paymentRepository.findAllByOrder_IdOrderByIdDesc(orderId).stream()
                .anyMatch(p -> METHOD_MOCK.equals(p.getPaymentMethod()));
        if (sent) {
            // Đã gửi ngân hàng một lần: không trừ lại, đối soát sẽ tra cứu kết quả.
            return null;
        }
        Payment payment = paymentRepository.save(Payment.builder()
                .order(order)
                .paymentMethod(METHOD_MOCK)
                .amount((double) Math.round(order.getFinalAmount() == null ? 0 : order.getFinalAmount()))
                .status(PaymentStatus.CHO_THANH_TOAN)
                .scenario(scenario == null || scenario.isBlank() ? null : scenario.trim().toUpperCase(Locale.ROOT))
                .build());
        payment.setTransactionCode("CARD-" + order.getId() + "-" + payment.getId());
        return paymentRepository.save(payment).getId();
    }

    // ---------------------------------------------------------------- đối soát

    /** Tra cứu ngân hàng cho các thanh toán thẻ giả lập chưa có kết quả (quá thời gian chờ, ứng dụng tắt giữa chừng). */
    @Scheduled(
            fixedDelayString = "${app.mock-bank.reconcile-ms:15000}",
            initialDelayString = "${app.mock-bank.reconcile-ms:15000}")
    public void reconcile() {
        // Chỉ tra cứu khi lời gọi trừ tiền chắc chắn đã xong (quá thời gian chờ), tránh giẫm lên lời gọi đang chạy.
        LocalDateTime before = LocalDateTime.now().minusNanos((readTimeoutMs + 5_000) * 1_000_000L);
        List<Long> pending = paymentRepository.findPendingIds(METHOD_MOCK, before, PageRequest.of(0, 50));
        for (Long id : pending) {
            try {
                reconcile(id);
            } catch (RuntimeException e) {
                log.warn("Cannot reconcile card payment {}: {}", id, e.getMessage());
            }
        }
    }

    void reconcile(Long paymentId) {
        Payment payment = paymentRepository.findById(paymentId).orElse(null);
        if (payment == null || payment.getStatus() != PaymentStatus.CHO_THANH_TOAN) {
            return;
        }
        MockBankClient.Result result = bank.query(payment.getTransactionCode());
        if (result.kind() == MockBankClient.Kind.NOT_REACHED
                || result.kind() == MockBankClient.Kind.TIMEOUT
                || result.kind() == MockBankClient.Kind.BANK_ERROR) {
            log.info("Reconcile {}: bank still unavailable", payment.getTransactionCode());
            return;
        }
        tx.executeWithoutResult(s -> apply(paymentId, result));
    }

    // ---------------------------------------------------------------- ghi kết quả

    /** Áp câu trả lời của ngân hàng vào lần thanh toán và đơn (một lần; gọi lại với thanh toán đã chốt không đổi gì). */
    void apply(Long paymentId, MockBankClient.Result r) {
        Payment payment = paymentRepository.findByIdForUpdate(paymentId).orElse(null);
        if (payment == null || payment.getStatus() != PaymentStatus.CHO_THANH_TOAN) {
            return;
        }
        switch (r.kind()) {
            case ANSWERED -> {
                payment.setResponseCode(r.text("responseCode"));
                payment.setGatewayTransactionNo(r.text("bankTransactionNo"));
                String message = r.text("message");
                if ("APPROVED".equals(r.status())) {
                    succeed(payment, message);
                } else if ("DECLINED".equals(r.status())) {
                    fail(payment, message == null ? "ngân hàng từ chối" : message);
                } else {
                    payment.setMessage(message == null ? "Ngân hàng đang xử lý" : message);
                    paymentRepository.save(payment);
                }
            }
            // Tra cứu mà ngân hàng không có giao dịch: yêu cầu chưa từng tới ngân hàng → chắc chắn chưa trừ tiền.
            case NOT_FOUND -> fail(payment, "Ngân hàng không ghi nhận giao dịch");
            case TIMEOUT, NOT_REACHED, BANK_ERROR -> {
                payment.setMessage(r.error() + " — đang chờ tra cứu lại");
                paymentRepository.save(payment);
            }
        }
        log.info("Card payment {} -> {} ({})", payment.getTransactionCode(), payment.getStatus(), payment.getMessage());
    }

    private void succeed(Payment payment, String message) {
        payment.setStatus(PaymentStatus.DA_THANH_TOAN);
        payment.setPaidAt(LocalDateTime.now());
        payment.setMessage(message == null ? "Giao dịch thành công" : message);
        paymentRepository.save(payment);

        Order order = orderRepository.findByIdForUpdate(payment.getOrder().getId()).orElseThrow();
        PaymentStatus previous = order.getPaymentStatus();
        if (previous == PaymentStatus.DA_THANH_TOAN) {
            return;
        }
        order.setPaymentStatus(PaymentStatus.DA_THANH_TOAN);
        boolean autoConfirmed = false;
        if (order.getStatus() == OrderStatus.CHUA_XAC_NHAN) {
            // Trả trước thì cửa hàng không cần gọi xác nhận nữa.
            order.setStatus(OrderStatus.DA_XAC_NHAN);
            autoConfirmed = true;
        }
        orderRepository.save(order);
        if (autoConfirmed) {
            timeline.record(order, OrderStatus.DA_XAC_NHAN, null,
                    "Đã thanh toán bằng thẻ (mã " + payment.getTransactionCode() + ")");
        }
        if (order.getStatus() == OrderStatus.DA_HUY) {
            // Đơn đã huỷ mà tiền vẫn về: giữ đơn huỷ, ghi nhận đã nhận tiền để cửa hàng hoàn.
            log.error("Card payment {} succeeded for cancelled order {} - refund needed",
                    payment.getTransactionCode(), order.getCode());
            notifications.paidAfterCancel(order);
        }
        notifications.paymentChanged(order, previous);
    }

    private void fail(Payment payment, String message) {
        payment.setStatus(PaymentStatus.THAT_BAI);
        payment.setMessage(message);
        paymentRepository.save(payment);

        Order order = orderRepository.findByIdForUpdate(payment.getOrder().getId()).orElseThrow();
        PaymentStatus previous = order.getPaymentStatus();
        if (previous == PaymentStatus.DA_THANH_TOAN) {
            return;
        }
        if (previous != PaymentStatus.THAT_BAI) {
            order.setPaymentStatus(PaymentStatus.THAT_BAI);
            orderRepository.save(order);
            notifications.paymentChanged(order, previous);
        }
        // Thẻ bị từ chối: huỷ đơn để trả hàng về kho và hoàn xu (khách đặt lại nếu muốn).
        if (order.getStatus() == OrderStatus.CHUA_XAC_NHAN
                && orderService.autoTransition(order.getId(), OrderStatus.CHUA_XAC_NHAN, OrderStatus.DA_HUY,
                        DECLINED + message)) {
            log.info("Order {} cancelled: card payment {} declined", order.getCode(), payment.getTransactionCode());
        }
    }

    private static void sleep(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}
