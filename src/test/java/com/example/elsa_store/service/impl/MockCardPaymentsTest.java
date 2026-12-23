package com.example.elsa_store.service.impl;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.ArgumentMatchers.isNull;
import static org.mockito.ArgumentMatchers.startsWith;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import com.example.elsa_store.constant.OrderStatus;
import com.example.elsa_store.constant.PaymentStatus;
import com.example.elsa_store.entity.Order;
import com.example.elsa_store.entity.Payment;
import com.example.elsa_store.repository.OrderRepository;
import com.example.elsa_store.repository.PaymentRepository;
import com.example.elsa_store.service.OrderNotificationService;
import com.example.elsa_store.service.OrderService;

/** Thẻ giả lập: duyệt, từ chối (huỷ đơn, trả kho), chưa rõ kết quả (giữ chờ, tra cứu sau), không trừ tiền hai lần. */
class MockCardPaymentsTest {

    private final PaymentRepository payments = mock(PaymentRepository.class);
    private final OrderRepository orders = mock(OrderRepository.class);
    private final OrderService orderService = mock(OrderService.class);
    private final OrderTimeline timeline = mock(OrderTimeline.class);
    private final OrderNotificationService notifications = mock(OrderNotificationService.class);
    private final MockBankClient bank = mock(MockBankClient.class);
    private final MockCardPayments cards = new MockCardPayments(payments, orders, orderService, timeline, notifications,
            bank, new PaymentServiceImplTest.NoopTransactionManager(), 3000);

    private Order order;
    private final List<Payment> saved = new ArrayList<>();

    @BeforeEach
    void setUp() {
        order = new Order();
        order.setId(10L);
        order.setCode("ORD-10");
        order.setPaymentMethod(MockCardPayments.METHOD_MOCK);
        order.setPaymentStatus(PaymentStatus.CHO_THANH_TOAN);
        order.setStatus(OrderStatus.CHUA_XAC_NHAN);
        order.setFinalAmount(150_000.0);
        when(orders.findByIdForUpdate(10L)).thenReturn(Optional.of(order));
        when(payments.findAllByOrder_IdOrderByIdDesc(10L)).thenAnswer(inv -> List.copyOf(saved));
        when(payments.save(any(Payment.class))).thenAnswer(inv -> {
            Payment p = inv.getArgument(0);
            if (p.getId() == null) {
                p.setId(77L);
                saved.add(p);
                when(payments.findById(77L)).thenReturn(Optional.of(p));
                when(payments.findByIdForUpdate(77L)).thenReturn(Optional.of(p));
            }
            return p;
        });
    }

    private static MockBankClient.Result answered(String status, String message) {
        return new MockBankClient.Result(MockBankClient.Kind.ANSWERED,
                Map.of("status", status, "message", message, "responseCode", "APPROVED".equals(status) ? "00" : "51"),
                null);
    }

    @Test
    void approvedChargeMarksOrderPaidAndConfirmsIt() {
        when(bank.charge(anyString(), anyLong(), any())).thenReturn(answered("APPROVED", "Giao dịch thành công"));

        cards.charge(10L, "success");

        Payment p = saved.get(0);
        assertEquals("CARD-10-77", p.getTransactionCode());
        assertEquals("SUCCESS", p.getScenario());
        assertEquals(150_000.0, p.getAmount());
        verify(bank).charge("CARD-10-77", 150_000L, "SUCCESS");
        assertEquals(PaymentStatus.DA_THANH_TOAN, p.getStatus());
        assertNotNull(p.getPaidAt());
        assertEquals(PaymentStatus.DA_THANH_TOAN, order.getPaymentStatus());
        assertEquals(OrderStatus.DA_XAC_NHAN, order.getStatus());
        verify(timeline).record(eq(order), eq(OrderStatus.DA_XAC_NHAN), isNull(), startsWith("Đã thanh toán bằng thẻ"));
        verify(notifications).paymentChanged(order, PaymentStatus.CHO_THANH_TOAN);
        verify(orderService, never()).autoTransition(anyLong(), any(), any(), any());
    }

    @Test
    void declinedChargeCancelsTheOrderSoStockGoesBack() {
        when(bank.charge(anyString(), anyLong(), any())).thenReturn(answered("DECLINED", "Tài khoản không đủ số dư"));

        cards.charge(10L, null);

        assertEquals(PaymentStatus.THAT_BAI, saved.get(0).getStatus());
        assertEquals(PaymentStatus.THAT_BAI, order.getPaymentStatus());
        verify(orderService).autoTransition(10L, OrderStatus.CHUA_XAC_NHAN, OrderStatus.DA_HUY,
                MockCardPayments.DECLINED + "Tài khoản không đủ số dư");
    }

    @Test
    void timeoutLeavesOrderPendingUntilReconciled() {
        when(bank.charge(anyString(), anyLong(), any())).thenReturn(new MockBankClient.Result(
                MockBankClient.Kind.TIMEOUT, null, "Ngân hàng không phản hồi trong thời gian chờ"));

        cards.charge(10L, "SLOW");

        Payment p = saved.get(0);
        assertEquals(PaymentStatus.CHO_THANH_TOAN, p.getStatus());
        assertEquals(PaymentStatus.CHO_THANH_TOAN, order.getPaymentStatus());
        assertEquals(OrderStatus.CHUA_XAC_NHAN, order.getStatus());
        verify(orderService, never()).autoTransition(anyLong(), any(), any(), any());

        // Đối soát: ngân hàng đã duyệt (kịch bản SLOW) → đơn đã trả.
        when(bank.query("CARD-10-77")).thenReturn(answered("APPROVED", "Giao dịch thành công"));
        cards.reconcile(77L);
        assertEquals(PaymentStatus.DA_THANH_TOAN, order.getPaymentStatus());
        assertEquals(OrderStatus.DA_XAC_NHAN, order.getStatus());
    }

    @Test
    void reconcileCancelsWhenTheBankNeverReceivedTheCharge() {
        when(bank.charge(anyString(), anyLong(), any())).thenReturn(
                new MockBankClient.Result(MockBankClient.Kind.BANK_ERROR, null, "Ngân hàng báo lỗi 500"));
        cards.charge(10L, "ERROR");
        assertEquals(PaymentStatus.CHO_THANH_TOAN, saved.get(0).getStatus());

        when(bank.query("CARD-10-77"))
                .thenReturn(new MockBankClient.Result(MockBankClient.Kind.NOT_FOUND, null, "Not Found"));
        cards.reconcile(77L);
        assertEquals(PaymentStatus.THAT_BAI, saved.get(0).getStatus());
        verify(orderService).autoTransition(eq(10L), eq(OrderStatus.CHUA_XAC_NHAN), eq(OrderStatus.DA_HUY),
                startsWith(MockCardPayments.DECLINED));
    }

    @Test
    void unreachableBankIsRetriedThenLeftPending() {
        when(bank.charge(anyString(), anyLong(), any())).thenReturn(
                new MockBankClient.Result(MockBankClient.Kind.NOT_REACHED, null, "Không kết nối được ngân hàng"));

        cards.charge(10L, null);

        verify(bank, times(MockCardPayments.MAX_CONNECT_RETRIES + 1)).charge(anyString(), anyLong(), any());
        assertEquals(PaymentStatus.CHO_THANH_TOAN, saved.get(0).getStatus());
    }

    @Test
    void neverChargesTwiceForTheSameOrder() {
        when(bank.charge(anyString(), anyLong(), any())).thenReturn(answered("APPROVED", "ok"));
        cards.charge(10L, null);
        order.setPaymentStatus(PaymentStatus.CHO_THANH_TOAN);

        cards.charge(10L, null);

        verify(bank, times(1)).charge(anyString(), anyLong(), any());
        assertEquals(1, saved.size());
    }

    @Test
    void cancelledOrPaidOrdersAreNotCharged() {
        order.setStatus(OrderStatus.DA_HUY);
        cards.charge(10L, null);
        order.setStatus(OrderStatus.CHUA_XAC_NHAN);
        order.setPaymentMethod("COD");
        cards.charge(10L, null);

        verify(bank, never()).charge(anyString(), anyLong(), any());
        verify(payments, never()).save(any());
    }
}
