package com.vanphuc.ministore.service;

import com.vanphuc.ministore.dto.CartItemView;
import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.exception.UserException;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class CartService {

    private final ProductService productService;

    public CartService(ProductService productService) {
        this.productService = productService;
    }

    public Map<Long, Integer> createEmptyCart() {
        return new LinkedHashMap<>();
    }

    public void addToCart(Map<Long, Integer> cart, Long productId, Integer quantity) {
        if (quantity == null || quantity <= 0) {
            quantity = 1;
        }
        Product product = productService.findById(productId);
        int currentQuantity = cart.getOrDefault(productId, 0);
        int nextQuantity = currentQuantity + quantity;
        if (nextQuantity > product.getStockQuantity()) {
            throw new UserException("Không đủ số lượng tồn kho cho sản phẩm: " + product.getName());
        }
        cart.put(productId, nextQuantity);
    }

    public void updateQuantity(Map<Long, Integer> cart, Long productId, Integer quantity) {
        if (quantity == null || quantity <= 0) {
            cart.remove(productId);
            return;
        }
        Product product = productService.findById(productId);
        if (quantity > product.getStockQuantity()) {
            throw new UserException("Không đủ số lượng tồn kho cho sản phẩm: " + product.getName());
        }
        cart.put(productId, quantity);
    }

    public void removeItem(Map<Long, Integer> cart, Long productId) {
        cart.remove(productId);
    }

    public List<CartItemView> toCartItemViews(Map<Long, Integer> cart) {
        List<CartItemView> items = new ArrayList<>();
        for (Map.Entry<Long, Integer> entry : cart.entrySet()) {
            Product product = productService.findById(entry.getKey());
            Integer quantity = entry.getValue();
            BigDecimal subtotal = product.getPrice().multiply(BigDecimal.valueOf(quantity));
            items.add(new CartItemView(product, quantity, subtotal));
        }
        return items;
    }

    public BigDecimal calculateTotal(List<CartItemView> items) {
        return items.stream()
                .map(CartItemView::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
}
