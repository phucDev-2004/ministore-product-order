package com.vanphuc.ministore.service;

import com.vanphuc.ministore.dto.CartItemView;
import com.vanphuc.ministore.entity.CustomerOrder;
import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.enums.ProductStatus;
import com.vanphuc.ministore.exception.UserException;
import com.vanphuc.ministore.repository.OrderRepository;
import com.vanphuc.ministore.repository.ProductRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class OrderServiceTest {

    @Mock
    private OrderRepository orderRepository;

    @Mock
    private ProductRepository productRepository;

    @InjectMocks
    private OrderService orderService;

    @Test
    void testCreateOrder_Success() {
        Product product = new Product();
        product.setId(1L);
        product.setPrice(new BigDecimal("15000"));
        product.setStockQuantity(10);
        product.setStatus(ProductStatus.ACTIVE);

        when(productRepository.findById(1L)).thenReturn(Optional.of(product));
        when(orderRepository.save(any(CustomerOrder.class))).thenAnswer(i -> i.getArguments()[0]);

        Map<Long, Integer> cart = new HashMap<>();
        cart.put(1L, 2);

        CustomerOrder createdOrder = orderService.createOrder("Nguyen Van A", "0123456789", "123 Street", "Giao nhanh", cart);

        assertNotNull(createdOrder);
        assertEquals("Nguyen Van A", createdOrder.getCustomerName());
        assertEquals(new BigDecimal("30000"), createdOrder.getTotalAmount());
        assertEquals(8, product.getStockQuantity());
        verify(productRepository, times(0)).save(product);
        verify(orderRepository, times(1)).save(any(CustomerOrder.class));
    }

    @Test
    void testCreateOrder_NotEnoughStock_ThrowsException() {
        Product product = new Product();
        product.setId(1L);
        product.setName("Coca Cola");
        product.setPrice(new BigDecimal("10000"));
        product.setStockQuantity(1); // Only 1 in stock
        product.setStatus(ProductStatus.ACTIVE);

        when(productRepository.findById(1L)).thenReturn(Optional.of(product));

        Map<Long, Integer> cart = new HashMap<>();
        cart.put(1L, 2);

        UserException exception = assertThrows(UserException.class, () -> {
            orderService.createOrder("Nguyen Van A", "0123456789", "123 Street", null, cart);
        });

        assertTrue(exception.getMessage().contains("Không đủ số lượng"));
        verify(orderRepository, never()).save(any(CustomerOrder.class));
    }
}
