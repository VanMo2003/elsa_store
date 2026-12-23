
package com.example.elsa_store.repository;

import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Page;
import com.example.elsa_store.entity.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CustomerRepository extends JpaRepository<Customer, Long> {

    Optional<Customer> findByUser_Id(Long userId);

    /** Khách của một cửa hàng: đã từng mua ở đó hoặc là khách vãng lai do cửa hàng tạo. */
    @Query("""
        select distinct c from Customer c
        where c.store.id = :storeId
           or c.id in (select o.customer.id from Order o where o.store.id = :storeId and o.customer is not null)
        order by c.id desc
    """)
    List<Customer> findAllOfStore(@Param("storeId") Long storeId);

    /**
     * Trang khách (mới nhất trước) cho màn quản lý: {@code storeId} null = mọi khách (ADMIN); {@code kw} là mẫu LIKE đã
     * chữ thường, tìm theo tên / số điện thoại / email — của hồ sơ khách hoặc của tài khoản (khách có tài khoản để
     * trống các cột này trên hồ sơ, app hiện thông tin của tài khoản).
     */
    @Query(value = """
        select c from Customer c left join c.user u
        where (:storeId is null or c.store.id = :storeId
               or c.id in (select o.customer.id from Order o where o.store.id = :storeId and o.customer is not null))
          and (:kw is null or lower(c.fullName) like :kw or lower(u.fullName) like :kw
               or c.phone like :kw or u.phone like :kw or lower(c.email) like :kw or lower(u.email) like :kw)
        order by c.id desc
    """, countQuery = """
        select count(c) from Customer c left join c.user u
        where (:storeId is null or c.store.id = :storeId
               or c.id in (select o.customer.id from Order o where o.store.id = :storeId and o.customer is not null))
          and (:kw is null or lower(c.fullName) like :kw or lower(u.fullName) like :kw
               or c.phone like :kw or u.phone like :kw or lower(c.email) like :kw or lower(u.email) like :kw)
    """)
    Page<Customer> pageOfStore(@Param("storeId") Long storeId, @Param("kw") String kw, Pageable pageable);

    /** Tìm khách theo số điện thoại (ưu tiên số trên hồ sơ, sau đó số của tài khoản). */
    @Query("""
        select c from Customer c left join c.user u
        where c.phone = :phone or u.phone = :phone
    """)
    List<Customer> findAllByPhone(@Param("phone") String phone);
}
