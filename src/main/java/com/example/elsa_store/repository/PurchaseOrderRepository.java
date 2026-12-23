package com.example.elsa_store.repository;

import com.example.elsa_store.entity.PurchaseOrder;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PurchaseOrderRepository extends JpaRepository<PurchaseOrder, Long> {
    List<PurchaseOrder> findAllByStore_Id(Long storeId);

    /** Phiếu nhập mới nhất trước. {@code storeId} / {@code status} null = không lọc. */
    @Query("""
        select p from PurchaseOrder p
        where (:storeId is null or p.store.id = :storeId)
          and (:status is null or p.status = :status)
        order by p.id desc
    """)
    List<PurchaseOrder> search(@Param("storeId") Long storeId, @Param("status") Integer status);

    /** Bản phân trang của {@link #search}; {@code kw}: mẫu LIKE đã chữ thường theo mã phiếu / tên nhà cung cấp. */
    @Query(value = """
        select p from PurchaseOrder p left join p.supplier s
        where (:storeId is null or p.store.id = :storeId)
          and (:status is null or p.status = :status)
          and (:kw is null or lower(p.code) like :kw or lower(s.name) like :kw)
        order by p.id desc
    """, countQuery = """
        select count(p) from PurchaseOrder p left join p.supplier s
        where (:storeId is null or p.store.id = :storeId)
          and (:status is null or p.status = :status)
          and (:kw is null or lower(p.code) like :kw or lower(s.name) like :kw)
    """)
    Page<PurchaseOrder> page(@Param("storeId") Long storeId, @Param("status") Integer status, @Param("kw") String kw,
                             Pageable pageable);

    /** Khoá phiếu khi nhập kho / huỷ: bấm hai lần cùng lúc cũng chỉ cộng kho một lần. */
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("select p from PurchaseOrder p where p.id = :id")
    Optional<PurchaseOrder> findByIdForUpdate(@Param("id") Long id);

    boolean existsByCode(String code);
}
