package com.example.elsa_store.service;

import com.example.elsa_store.dto.request.PurchaseOrderRequest;
import com.example.elsa_store.dto.response.PurchaseOrderResponse;

import java.util.List;

/**
 * Phiếu nhập hàng. Chủ và quản lý tạo phiếu nháp, sửa thoải mái, rồi bấm "nhập kho": hàng được cộng vào kho, giá vốn tính
 * lại theo bình quân gia quyền, mỗi dòng ghi thẻ kho. Phiếu đã nhập kho bị khoá (không sửa / huỷ / xoá). ADMIN chỉ xem.
 */
public interface PurchaseOrderService {

    /** {@code status} null = mọi trạng thái; {@code storeId} chỉ ADMIN dùng (null = toàn hệ thống). */
    List<PurchaseOrderResponse> list(Integer status, Long storeId);

    /** Bản phân trang của {@link #list}, tìm theo mã phiếu / nhà cung cấp. */
    com.example.elsa_store.dto.response.PageResponse<PurchaseOrderResponse> page(
            Integer status, Long storeId, String keyword, int page, int size);

    PurchaseOrderResponse get(Long id);

    PurchaseOrderResponse create(PurchaseOrderRequest request);

    PurchaseOrderResponse update(Long id, PurchaseOrderRequest request);

    PurchaseOrderResponse receive(Long id);

    PurchaseOrderResponse cancel(Long id);

    /** Chỉ xoá được phiếu nháp hoặc đã huỷ — phiếu đã nhập kho là chứng từ của thẻ kho. */
    void delete(Long id);
}
