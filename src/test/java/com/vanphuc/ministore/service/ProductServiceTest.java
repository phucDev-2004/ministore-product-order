package com.vanphuc.ministore.service;

import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.enums.ProductStatus;
import com.vanphuc.ministore.exception.UserException;
import com.vanphuc.ministore.repository.ProductRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class ProductServiceTest {

    @Mock
    private ProductRepository productRepository;

    @InjectMocks
    private ProductService productService;

    @Test
    void testFindById_Success() {
        Product product = new Product();
        product.setId(10L);
        product.setName("Test Product");
        when(productRepository.findById(10L)).thenReturn(Optional.of(product));

        Product found = productService.findById(10L);

        assertNotNull(found);
        assertEquals("Test Product", found.getName());
    }

    @Test
    void testFindById_NotFound_ThrowsException() {

        when(productRepository.findById(99L)).thenReturn(Optional.empty());

        UserException exception = assertThrows(UserException.class, () -> {
            productService.findById(99L);
        });
        
        assertTrue(exception.getMessage().contains("Không tìm thấy sản phẩm"));
    }

    @Test
    void testSaveProduct_AssignsDefaultStatus() {
        Product product = new Product();
        product.setName("New Item");
        
        when(productRepository.save(any(Product.class))).thenAnswer(i -> i.getArguments()[0]);

        Product saved = productService.save(product);

        assertEquals(ProductStatus.ACTIVE, saved.getStatus());
        verify(productRepository, times(1)).save(product);
    }

    @Test
    void testSoftDelete() {
        Product product = new Product();
        product.setId(5L);
        product.setStatus(ProductStatus.ACTIVE);
        
        when(productRepository.findById(5L)).thenReturn(Optional.of(product));

        productService.softDelete(5L);

        assertEquals(ProductStatus.INACTIVE, product.getStatus());
    }
}
