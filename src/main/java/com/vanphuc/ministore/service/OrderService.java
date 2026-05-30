package com.vanphuc.ministore.service;

import com.vanphuc.ministore.entity.CustomerOrder;
import com.vanphuc.ministore.entity.OrderItem;
import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.enums.OrderStatus;
import com.vanphuc.ministore.enums.ProductStatus;
import com.vanphuc.ministore.exception.UserException;
import com.vanphuc.ministore.repository.OrderRepository;
import com.vanphuc.ministore.repository.ProductRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

@Service
public class OrderService {

    private final OrderRepository orderRepository;
    private final ProductRepository productRepository;

    public OrderService(OrderRepository orderRepository, ProductRepository productRepository) {
        this.orderRepository = orderRepository;
        this.productRepository = productRepository;
    }

    public List<CustomerOrder> findAll() {
        return orderRepository.findAllByOrderByCreatedAtDesc();
    }

    // Admin: offset-based pagination
    public Page<CustomerOrder> findAllPaged(int page, int size) {
        return orderRepository.findAllByOrderByCreatedAtDesc(PageRequest.of(page, size));
    }

    public CustomerOrder findById(Long id) {
        return orderRepository.findById(id)
                .orElseThrow(() -> new UserException("Không tìm thấy đơn hàng với ID: " + id));
    }

    @Transactional
    public CustomerOrder createOrder(String customerName,
                                     String phone,
                                     String address,
                                     String note,
                                     Map<Long, Integer> cart) {
        if (cart == null || cart.isEmpty()) {
            throw new UserException("Giỏ hàng trống");
        }
        if (isBlank(customerName) || isBlank(phone) || isBlank(address)) {
            throw new UserException("Tên khách hàng, số điện thoại và địa chỉ là bắt buộc");
        }

        CustomerOrder order = new CustomerOrder();
        order.setCustomerName(customerName.trim());
        order.setPhone(phone.trim());
        order.setAddress(address.trim());
        order.setNote(note);
        order.setStatus(OrderStatus.PENDING);

        BigDecimal total = BigDecimal.ZERO;

        for (Map.Entry<Long, Integer> entry : cart.entrySet()) {
            Long productId = entry.getKey();
            Integer quantity = entry.getValue();

            if (quantity == null || quantity <= 0) {
                continue;
            }

            Product product = productRepository.findById(productId)
                    .orElseThrow(() -> new UserException("Không tìm thấy sản phẩm với ID: " + productId));

            if (product.getStatus() != ProductStatus.ACTIVE) {
                throw new UserException("Sản phẩm đã ngừng bán: " + product.getName());
            }

            if (product.getStockQuantity() < quantity) {
                throw new UserException("Không đủ số lượng tồn kho cho sản phẩm: " + product.getName());
            }

            product.setStockQuantity(product.getStockQuantity() - quantity);

            BigDecimal subtotal = product.getPrice().multiply(BigDecimal.valueOf(quantity));
            total = total.add(subtotal);

            OrderItem item = new OrderItem();
            item.setProduct(product);
            item.setProductName(product.getName());
            item.setPrice(product.getPrice());
            item.setQuantity(quantity);
            item.setSubtotal(subtotal);
            order.addItem(item);
        }

        if (order.getItems().isEmpty()) {
            throw new UserException("Đơn hàng không có sản phẩm hợp lệ");
        }

        order.setTotalAmount(total);
        return orderRepository.save(order);
    }

    @Transactional
    public void updateStatus(Long orderId, OrderStatus status) {
        CustomerOrder order = findById(orderId);
        order.setStatus(status);
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
