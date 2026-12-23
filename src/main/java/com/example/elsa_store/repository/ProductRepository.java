
package com.example.elsa_store.repository;

import com.example.elsa_store.entity.Product;
import org.springframework.data.domain.Pageable;
import org.springframework.data.repository.query.Param;
import org.springframework.data.domain.Page;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long>, JpaSpecificationExecutor<Product> {
    List<Product> findAllByCategory_Id(Long categoryId);

    long countByCategory_Id(Long categoryId);

    /** Số sản phẩm theo danh mục: mỗi dòng {categoryId, số sản phẩm}. */
    @Query("select p.category.id, count(p) from Product p where p.category is not null group by p.category.id")
    List<Object[]> countByCategory();

    List<Product> findAllByStore_Id(Long storeId);

    /**
     * Sản phẩm đang bán của các cửa hàng đã duyệt — danh sách công khai cho khách. Lọc theo danh mục gốc thì lấy cả
     * sản phẩm của danh mục con (chọn "Áo" ra cả "Áo sơ mi").
     */
    String PUBLIC_FROM = """
        from Product p left join p.category c left join c.parent cp
        where (p.status is null or p.status = 1)
          and (p.store is null
               or p.store.approvalStatus = com.example.elsa_store.constant.ApprovalStatus.APPROVED
               or p.store.approvalStatus is null)
          and (p.store is null or (p.store.suspended is null or p.store.suspended = false))
          and (:categoryId is null or exists (
                select k.id from Category k left join k.parent kp
                where k.id = :categoryId
                  and ((kp.id is null and (lower(c.name) = lower(k.name) or lower(cp.name) = lower(k.name)))
                    or (kp.id is not null and lower(c.name) = lower(k.name) and lower(cp.name) = lower(kp.name)))))
          and (:storeId is null or p.store.id = :storeId)
    """;

    String PUBLIC_PRODUCTS = "select p " + PUBLIC_FROM + " order by p.id desc";

    /** Đếm cho bản phân trang của {@link #PUBLIC_PRODUCTS}. */
    String PUBLIC_COUNT = "select count(p) " + PUBLIC_FROM;


    @Query(PUBLIC_PRODUCTS)
    List<Product> findPublic(@Param("categoryId") Long categoryId, @Param("storeId") Long storeId);

    /** Tên sản phẩm đang bán khớp mẫu {@code like} (đã thoát ký tự đặc biệt), không trùng, sản phẩm mới trước. */
    @Query("""
        select p.name from Product p
        where (p.status is null or p.status = 1)
          and (p.store is null
               or p.store.approvalStatus = com.example.elsa_store.constant.ApprovalStatus.APPROVED
               or p.store.approvalStatus is null)
          and (p.store is null or (p.store.suspended is null or p.store.suspended = false))
          and lower(p.name) like :pattern escape '\\'
        group by p.name
        order by max(p.id) desc
    """)
    List<String> suggestNames(@Param("pattern") String pattern, Pageable pageable);

    /** Như {@link #findPublic(Long, Long)} nhưng giới hạn số dòng (mới nhất trước). */
    @Query(PUBLIC_PRODUCTS)
    List<Product> findPublic(@Param("categoryId") Long categoryId, @Param("storeId") Long storeId, Pageable pageable);

    /** Trang sản phẩm đang bán (danh mục / cửa hàng tuỳ chọn), mới nhất trước. */
    @Query(value = PUBLIC_PRODUCTS, countQuery = PUBLIC_COUNT)
    Page<Product> pagePublic(@Param("categoryId") Long categoryId, @Param("storeId") Long storeId, Pageable pageable);

    /**
     * Sản phẩm của một cửa hàng (mọi trạng thái) cho màn quản lý; {@code kw} là mẫu LIKE đã chữ thường, null = tất cả;
     * {@code categoryId} lọc theo danh mục (gồm danh mục con), null = mọi danh mục.
     */
    @Query(value = """
        select p from Product p left join p.category c
        where p.store.id = :storeId
          and (:kw is null or lower(p.name) like :kw or lower(c.name) like :kw or lower(p.description) like :kw)
          and (:status is null or p.status = :status)
          and (:categoryId is null or c.id = :categoryId or c.parent.id = :categoryId)
        order by p.id desc
    """, countQuery = """
        select count(p) from Product p left join p.category c
        where p.store.id = :storeId
          and (:kw is null or lower(p.name) like :kw or lower(c.name) like :kw or lower(p.description) like :kw)
          and (:status is null or p.status = :status)
          and (:categoryId is null or c.id = :categoryId or c.parent.id = :categoryId)
    """)
    Page<Product> pageOfStore(@Param("storeId") Long storeId, @Param("kw") String kw, @Param("status") Integer status,
                              @Param("categoryId") Long categoryId, Pageable pageable);

    long countByStore_Id(Long storeId);

    /** Sản phẩm đang bán của cửa hàng (trạng thái trống hoặc 1, như {@code ProductServiceImpl.isPublic}). */
    @Query("select count(p) from Product p where p.store.id = :storeId and (p.status is null or p.status = 1)")
    long countOnSale(@Param("storeId") Long storeId);
}
