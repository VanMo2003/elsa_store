package com.example.elsa_store.dto.request;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.*;

import java.util.List;

/**
 * Đặt đơn (khách) hoặc lập đơn tại quầy (nhân sự cửa hàng). Cũng dùng cho {@code POST /orders/quote} (chỉ cần
 * {@code items} và {@code couponCode}).
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OrderRequest {

    private Long customerId;
    private Long userId;

    /** Địa chỉ trong sổ địa chỉ của khách; hoặc gửi trực tiếp người nhận / SĐT / địa chỉ bên dưới. */
    private Long addressId;

    /**
     * 0 hoặc trống = thanh toán khi nhận hàng (COD); 1 = VNPay; 2 = thẻ giả lập (BE trừ tiền qua ngân hàng mô phỏng
     * ngay khi đặt đơn, chỉ cho đơn online).
     */
    private Long paymentMethod;

    /**
     * Chỉ dùng với thẻ giả lập: kịch bản của ngân hàng mô phỏng — SUCCESS, FAIL, SLOW (chậm quá thời gian chờ rồi mới
     * thành công), SLOW_FAIL, ERROR. Trống = kịch bản mặc định của ngân hàng mô phỏng.
     */
    @jakarta.validation.constraints.Pattern(
            regexp = "(?i)SUCCESS|FAIL|SLOW|SLOW_FAIL|ERROR",
            message = "must be SUCCESS, FAIL, SLOW, SLOW_FAIL or ERROR")
    private String paymentScenario;

    @Size(max = 100)
    private String receiverName;

    @Size(max = 20)
    private String receiverPhone;

    @Size(max = 500)
    private String shippingAddress;

    @Size(max = 255)
    private String note;

    @Size(max = 50)
    private String couponCode;

    /** Đặt từ giỏ hàng: các món đã đặt được bỏ khỏi giỏ. */
    private Boolean fromCart;

    /** Khách dùng xu thưởng để giảm giá (tối đa theo quy tắc ví xu); đơn tại quầy bỏ qua. */
    private Boolean useCoins;

    @NotNull
    @Valid
    private List<OrderItemRequest> items;

    public static class OrderItemRequest {
        @NotNull
        private Long productVariantId;

        @NotNull
        private Integer quantity;

        public Long getProductVariantId() { return productVariantId; }

        public void setProductVariantId(Long productVariantId) { this.productVariantId = productVariantId; }

        public Integer getQuantity() { return quantity; }

        public void setQuantity(Integer quantity) { this.quantity = quantity; }
    }
}
