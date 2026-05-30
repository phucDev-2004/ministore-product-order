package com.vanphuc.ministore.repository;

import com.vanphuc.ministore.entity.CustomerOrder;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OrderRepository extends JpaRepository<CustomerOrder, Long> {
    List<CustomerOrder> findAllByOrderByCreatedAtDesc();

    // Admin: offset-based pagination
    Page<CustomerOrder> findAllByOrderByCreatedAtDesc(Pageable pageable);
}
