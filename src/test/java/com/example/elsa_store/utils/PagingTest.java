package com.example.elsa_store.utils;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

import java.util.List;

import org.junit.jupiter.api.Test;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;

import com.example.elsa_store.dto.response.PageResponse;

class PagingTest {

    @Test
    void pageAndSizeAreClamped() {
        Pageable p = Paging.of(-3, 0);
        assertEquals(0, p.getPageNumber());
        assertEquals(1, p.getPageSize());
        assertEquals(Paging.MAX_SIZE, Paging.of(2, 100_000).getPageSize(), "không ai lấy được cả bảng một lần");
        assertEquals(2, Paging.of(2, 20).getPageNumber());
    }

    @Test
    void keywordBecomesASafeLowercaseLikePattern() {
        assertEquals("%áo thun%", Paging.likePattern("  Áo Thun "));
        assertEquals("%100 off%", Paging.likePattern("100% off"), "ký tự đại diện của LIKE bị bỏ");
        assertEquals("%ab%", Paging.likePattern("a_b\\"));
        assertNull(Paging.likePattern("   "));
        assertNull(Paging.likePattern("%_"));
        assertNull(Paging.likePattern(null));
    }

    @Test
    void mapKeepsPageMetadataAndConvertsTheWholeBatch() {
        PageImpl<Integer> page = new PageImpl<>(List.of(1, 2), PageRequest.of(1, 2), 5);
        PageResponse<String> res = Paging.map(page, list -> list.stream().map(i -> "#" + i).toList());
        assertEquals(List.of("#1", "#2"), res.getContent());
        assertEquals(1, res.getPage());
        assertEquals(2, res.getSize());
        assertEquals(5, res.getTotalElements());
        assertEquals(3, res.getTotalPages());
    }
}
