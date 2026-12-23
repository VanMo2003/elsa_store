package com.example.elsa_store.service.impl;

import java.net.SocketTimeoutException;
import java.net.http.HttpTimeoutException;
import java.time.Duration;
import java.util.Map;
import java.util.function.Supplier;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;

import lombok.extern.slf4j.Slf4j;

/**
 * Gọi ngân hàng mô phỏng (bank-mock, chạy riêng như một ngân hàng bên ngoài) với thời gian chờ có giới hạn và phân loại
 * lỗi:
 *
 * <ul>
 *   <li>{@link Kind#ANSWERED}: ngân hàng trả lời (APPROVED / DECLINED / PROCESSING).</li>
 *   <li>{@link Kind#NOT_REACHED}: không kết nối được — yêu cầu <b>chắc chắn chưa</b> tới ngân hàng, được gửi lại.</li>
 *   <li>{@link Kind#TIMEOUT}: đã gửi nhưng quá thời gian chờ — <b>không biết</b> ngân hàng đã trừ tiền chưa.</li>
 *   <li>{@link Kind#BANK_ERROR}: ngân hàng báo lỗi 5xx.</li>
 *   <li>{@link Kind#NOT_FOUND}: (tra cứu) ngân hàng không có giao dịch này.</li>
 * </ul>
 */
@Slf4j
@Component
public class MockBankClient {

    public enum Kind {
        ANSWERED,
        NOT_REACHED,
        TIMEOUT,
        BANK_ERROR,
        NOT_FOUND
    }

    public record Result(Kind kind, Map<String, Object> body, String error) {
        public String status() {
            return text("status");
        }

        public String text(String key) {
            return body == null || body.get(key) == null ? null : body.get(key).toString();
        }
    }

    private final RestClient client;

    public MockBankClient(
            @Value("${app.mock-bank.base-url:http://localhost:8091}") String baseUrl,
            @Value("${app.mock-bank.connect-timeout-ms:2000}") int connectTimeoutMs,
            @Value("${app.mock-bank.read-timeout-ms:3000}") int readTimeoutMs) {
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofMillis(connectTimeoutMs));
        factory.setReadTimeout(Duration.ofMillis(readTimeoutMs));
        this.client = RestClient.builder().baseUrl(baseUrl).requestFactory(factory).build();
    }

    /** Trừ tiền; cùng {@code reference} gửi lại thì ngân hàng trả kết quả cũ (không trừ hai lần). */
    public Result charge(String reference, long amount, String scenario) {
        return call(() -> client.post()
                .uri("/bank/charges")
                .body(scenario == null
                        ? Map.of("reference", reference, "amount", amount)
                        : Map.of("reference", reference, "amount", amount, "scenario", scenario))
                .retrieve()
                .body(Map.class));
    }

    /** Tra cứu kết quả của một lần trừ tiền (dùng khi lần gọi trước không có câu trả lời). */
    public Result query(String reference) {
        return call(() -> client.get()
                .uri("/bank/charges/{ref}", reference)
                .retrieve()
                .body(Map.class));
    }

    @SuppressWarnings("unchecked")
    private Result call(Supplier<Map> request) {
        try {
            return new Result(Kind.ANSWERED, (Map<String, Object>) request.get(), null);
        } catch (HttpClientErrorException.NotFound e) {
            return new Result(Kind.NOT_FOUND, null, e.getStatusText());
        } catch (HttpServerErrorException e) {
            log.warn("Mock bank answered {}", e.getStatusCode());
            return new Result(Kind.BANK_ERROR, null, "Ngân hàng báo lỗi " + e.getStatusCode().value());
        } catch (RestClientException e) {
            // Quá thời gian chờ có thể xảy ra lúc chờ kết nối, lúc chờ phản hồi hoặc lúc đang đọc thân phản hồi (khi đó
            // Spring bọc trong RestClientException chứ không phải ResourceAccessException): xét cả chuỗi nguyên nhân.
            Kind kind = classify(e);
            log.warn("Mock bank call failed: {} ({})", kind, e.getMostSpecificCause().toString());
            return switch (kind) {
                case TIMEOUT -> new Result(Kind.TIMEOUT, null, "Ngân hàng không phản hồi trong thời gian chờ");
                case NOT_REACHED -> new Result(Kind.NOT_REACHED, null, "Không kết nối được ngân hàng");
                default -> new Result(Kind.BANK_ERROR, null, "Ngân hàng trả lời không hợp lệ");
            };
        }
    }

    /**
     * Đọc quá thời gian chờ → TIMEOUT (yêu cầu có thể đã tới ngân hàng). Không kết nối được (kể cả quá thời gian chờ kết
     * nối) → NOT_REACHED (yêu cầu chắc chắn chưa tới). Còn lại → BANK_ERROR (không kết luận, tra cứu lại sau).
     */
    static Kind classify(Throwable error) {
        for (Throwable t = error; t != null; t = t.getCause() == t ? null : t.getCause()) {
            if (t instanceof SocketTimeoutException) {
                String message = t.getMessage() == null ? "" : t.getMessage().toLowerCase();
                return message.contains("connect") ? Kind.NOT_REACHED : Kind.TIMEOUT;
            }
            if (t instanceof HttpTimeoutException) {
                return Kind.TIMEOUT;
            }
            if (t instanceof java.net.ConnectException
                    || t instanceof java.net.UnknownHostException
                    || t instanceof java.net.NoRouteToHostException) {
                return Kind.NOT_REACHED;
            }
        }
        return error instanceof ResourceAccessException ? Kind.NOT_REACHED : Kind.BANK_ERROR;
    }
}
