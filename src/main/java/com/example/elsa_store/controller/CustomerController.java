
package com.example.elsa_store.controller;

import com.example.elsa_store.dto.common.ApiResponse;
import com.example.elsa_store.dto.request.CustomerRequest;
import com.example.elsa_store.dto.response.CustomerResponse;
import com.example.elsa_store.constant.CustomerSegment;
import com.example.elsa_store.dto.response.CustomerSegmentsResponse;
import com.example.elsa_store.service.CustomerSegments;
import com.example.elsa_store.service.CustomerService;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/customers")
public class CustomerController {

    private final CustomerService customerService;
    private final CustomerSegments customerSegments;
    private final com.example.elsa_store.service.SegmentCampaigns segmentCampaigns;
    private final com.example.elsa_store.service.CustomerSegmentExcel segmentExcel;

    public CustomerController(CustomerService customerService, CustomerSegments customerSegments,
                              com.example.elsa_store.service.SegmentCampaigns segmentCampaigns,
                              com.example.elsa_store.service.CustomerSegmentExcel segmentExcel) {
        this.customerService = customerService;
        this.customerSegments = customerSegments;
        this.segmentCampaigns = segmentCampaigns;
        this.segmentExcel = segmentExcel;
    }

    /** Chủ / quản lý: tải danh sách khách theo nhóm ra Excel ({@code segment} trống = mọi nhóm). */
    @GetMapping("/segments/export")
    public org.springframework.http.ResponseEntity<byte[]> exportSegments(
            @RequestParam(required = false) CustomerSegment segment) {
        byte[] file = segmentExcel.export(segment);
        String name = "khach-hang" + (segment == null ? "" : "-" + segment.name().toLowerCase().replace('_', '-')) + ".xlsx";
        return org.springframework.http.ResponseEntity.ok()
                .contentType(org.springframework.http.MediaType.parseMediaType(
                        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"))
                .header(org.springframework.http.HttpHeaders.CONTENT_DISPOSITION,
                        org.springframework.http.ContentDisposition.attachment()
                                .filename(name, java.nio.charset.StandardCharsets.UTF_8).build().toString())
                .body(file);
    }

    /**
     * Chủ / quản lý gửi ưu đãi (lời nhắn, có thể kèm mã giảm giá đang chạy) cho mọi khách có tài khoản trong nhóm; mỗi nhóm
     * tối đa một lần / 24 giờ (mã lỗi 1034).
     */
    @PostMapping("/segments/{segment}/offers")
    public ApiResponse<com.example.elsa_store.dto.response.SegmentCampaignResponse> sendOffer(
            @PathVariable CustomerSegment segment,
            @Valid @RequestBody com.example.elsa_store.dto.request.SegmentOfferRequest request) {
        return ApiResponse.ok(segmentCampaigns.send(segment, request));
    }

    /** 20 lần gửi ưu đãi gần nhất của cửa hàng. */
    @GetMapping("/segments/offers")
    public ApiResponse<List<com.example.elsa_store.dto.response.SegmentCampaignResponse>> offerHistory() {
        return ApiResponse.ok(segmentCampaigns.history());
    }

    /**
     * Chủ / quản lý: phân nhóm khách (VIP, thân thiết, mới, sắp rời bỏ, đã lâu không mua) theo đơn đã hoàn thành ở cửa
     * hàng; {@code segment} trống = mọi nhóm. Trả số khách mỗi nhóm và danh sách, chi nhiều nhất trước.
     */
    @GetMapping("/segments")
    public ApiResponse<CustomerSegmentsResponse> segments(@RequestParam(required = false) CustomerSegment segment) {
        return ApiResponse.ok(customerSegments.list(segment));
    }

    /** Nhân viên tạo hồ sơ khách vãng lai tại quầy. */
    @PostMapping
    public ApiResponse<CustomerResponse> create(@Valid @RequestBody CustomerRequest req) {
        return ApiResponse.ok(customerService.create(req));
    }

    /** Hồ sơ khách hàng của tài khoản USER đang đăng nhập. */
    @GetMapping("/me")
    public ApiResponse<CustomerResponse> getMe() {
        return ApiResponse.ok(customerService.getMe());
    }

    @PutMapping("/me")
    public ApiResponse<CustomerResponse> updateMe(@Valid @RequestBody CustomerRequest req) {
        return ApiResponse.ok(customerService.updateMe(req));
    }

    /** Tra cứu khách theo số điện thoại (nhân viên). */
    @GetMapping("/search")
    public ApiResponse<List<CustomerResponse>> search(@RequestParam String phone) {
        return ApiResponse.ok(customerService.searchByPhone(phone));
    }

    @PutMapping("/{id}")
    public ApiResponse<CustomerResponse> update(@PathVariable Long id,
                                                   @Valid @RequestBody CustomerRequest req) {
        return ApiResponse.ok(customerService.update(id, req));
    }

    @DeleteMapping("/{id}")
    public ApiResponse<Void> delete(@PathVariable Long id) {
        customerService.delete(id);
        return ApiResponse.ok(null);
    }

    @GetMapping("/{id}")
    public ApiResponse<CustomerResponse> getById(@PathVariable Long id) {
        return ApiResponse.ok(customerService.getById(id));
    }

    /** Bản phân trang của {@code GET /customers}, tìm theo tên / số điện thoại / email. */
    @GetMapping("/page")
    public ApiResponse<com.example.elsa_store.dto.response.PageResponse<CustomerResponse>> page(
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ApiResponse.ok(customerService.page(keyword, page, size));
    }

    /** Khách của cửa hàng người gọi. */
    @GetMapping
    public ApiResponse<List<CustomerResponse>> getAll() {
        return ApiResponse.ok(customerService.getAll());
    }
}
