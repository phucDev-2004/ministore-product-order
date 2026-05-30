package com.vanphuc.ministore.repository;

import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.enums.ProductStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ProductRepository extends JpaRepository<Product, Long> {
    List<Product> findByStatusOrderByCreatedAtDesc(ProductStatus status);
    List<Product> findAllByOrderByCreatedAtDesc();

    // Admin: offset-based pagination
    Page<Product> findAllByOrderByCreatedAtDesc(Pageable pageable);

    // User: cursor-based pagination (load more) - lấy sản phẩm ACTIVE có id < lastId
    @Query("SELECT p FROM Product p WHERE p.status = 'ACTIVE' AND p.id < :lastId ORDER BY p.id DESC")
    List<Product> findActiveBefore(@Param("lastId") Long lastId, Pageable pageable);

    // User: lần đầu tiên (chưa có lastId)
    @Query("SELECT p FROM Product p WHERE p.status = 'ACTIVE' ORDER BY p.id DESC")
    List<Product> findActiveFirst(Pageable pageable);
}
