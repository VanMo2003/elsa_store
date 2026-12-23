package com.example.elsa_store.service.impl;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.net.ConnectException;
import java.net.SocketTimeoutException;

import org.junit.jupiter.api.Test;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestClientException;

/** Phân loại lỗi gọi ngân hàng: chỉ "chắc chắn chưa tới" mới được gửi lại; quá thời gian chờ đọc thì không kết luận. */
class MockBankClientTest {

    @Test
    void readTimeoutWhileExtractingTheBodyIsATimeout() {
        // Ngân hàng chậm (kịch bản SLOW): hết thời gian chờ lúc đang đọc phản hồi.
        RestClientException e = new RestClientException("Error while extracting response",
                new SocketTimeoutException("Read timed out"));
        assertEquals(MockBankClient.Kind.TIMEOUT, MockBankClient.classify(e));
        assertEquals(MockBankClient.Kind.TIMEOUT,
                MockBankClient.classify(new ResourceAccessException("I/O", new SocketTimeoutException("Read timed out"))));
    }

    @Test
    void connectionProblemsMeanTheChargeNeverArrived() {
        assertEquals(MockBankClient.Kind.NOT_REACHED,
                MockBankClient.classify(new ResourceAccessException("I/O", new ConnectException("Connection refused"))));
        assertEquals(MockBankClient.Kind.NOT_REACHED, MockBankClient.classify(
                new ResourceAccessException("I/O", new SocketTimeoutException("Connect timed out"))));
    }

    @Test
    void anythingElseIsUndecided() {
        assertEquals(MockBankClient.Kind.BANK_ERROR, MockBankClient.classify(new RestClientException("bad json")));
    }
}
