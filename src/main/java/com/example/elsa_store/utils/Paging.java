package com.example.elsa_store.utils;

import java.util.List;
import java.util.Locale;
import java.util.function.Function;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;

import com.example.elsa_store.dto.response.PageResponse;

/** Tham số phân trang dùng chung cho các API {@code .../page}. */
public final class Paging {

    /** Một trang tối đa chừng này dòng, để không ai xin cả bảng trong một lần gọi. */
    public static final int MAX_SIZE = 100;

    private Paging() {}

    /** {@code page} từ 0; {@code size} ép vào khoảng 1..100. */
    public static Pageable of(int page, int size) {
        return PageRequest.of(Math.max(page, 0), Math.min(Math.max(size, 1), MAX_SIZE));
    }

    /** "  Áo Thun " → "%áo thun%"; bỏ ký tự đại diện của LIKE (%, _, \) người dùng gõ vào; trống → null (không lọc). */
    public static String likePattern(String keyword) {
        if (keyword == null) {
            return null;
        }
        String text = keyword.strip().toLowerCase(Locale.ROOT).replace("\\", "").replace("%", "").replace("_", "");
        return text.isEmpty() ? null : "%" + text + "%";
    }

    /** Đổi một trang entity sang trang phản hồi, đổi cả lô một lần (để presenter gom truy vấn phụ). */
    public static <E, R> PageResponse<R> map(Page<E> page, Function<List<E>, List<R>> convert) {
        return PageResponse.<R>builder()
                .content(convert.apply(page.getContent()))
                .page(page.getNumber())
                .size(page.getSize())
                .totalElements(page.getTotalElements())
                .totalPages(page.getTotalPages())
                .build();
    }
}
