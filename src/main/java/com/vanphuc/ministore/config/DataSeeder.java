package com.vanphuc.ministore.config;

import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.enums.ProductStatus;
import com.vanphuc.ministore.repository.ProductRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;

@Component
public class DataSeeder implements CommandLineRunner {

    private final ProductRepository productRepository;

    public DataSeeder(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    @Override
    public void run(String... args) {
        if (productRepository.count() > 0) {
            return;
        }

        productRepository.save(createProduct(
                "Coca-Cola Original 320ml",
                "Nước ngọt có ga lon 320ml, giải khát cực mát.",
                "https://images.unsplash.com/photo-1554866585-cd94860890b7?q=80&w=800&auto=format&fit=crop",
                new BigDecimal("10000"),
                50
        ));

        productRepository.save(createProduct(
                "Sandwich Dăm Bông Phô Mai",
                "Sandwich ăn liền tiện lợi cho bữa sáng nhanh gọn.",
                "https://images.unsplash.com/photo-1528735602780-2552fd46c7af?q=80&w=800&auto=format&fit=crop",
                new BigDecimal("25000"),
                30
        ));

        productRepository.save(createProduct(
                "Nước Suối 500ml",
                "Nước khoáng tinh khiết đóng chai tiện dụng.",
                "https://images.unsplash.com/photo-1523362628745-0c100150b504?q=80&w=800&auto=format&fit=crop",
                new BigDecimal("7000"),
                100
        ));

        productRepository.save(createProduct(
                "Mì Ly Tôm Chua Cay",
                "Mì ly ăn liền nóng hổi, pha ăn ngay tại cửa hàng.",
                "https://images.unsplash.com/photo-1612929633738-8fe44f7ec841?q=80&w=800&auto=format&fit=crop",
                new BigDecimal("18000"),
                40
        ));
    }

    private Product createProduct(String name, String description, String imageUrl, BigDecimal price, Integer stockQuantity) {
        Product product = new Product();
        product.setName(name);
        product.setDescription(description);
        product.setImageUrl(imageUrl);
        product.setPrice(price);
        product.setStockQuantity(stockQuantity);
        product.setStatus(ProductStatus.ACTIVE);
        return product;
    }
}
