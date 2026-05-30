package com.vanphuc.ministore.service;

import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.enums.ProductStatus;
import com.vanphuc.ministore.exception.UserException;
import com.vanphuc.ministore.repository.ProductRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.ArrayList;
import java.util.stream.Collectors;
import org.springframework.web.multipart.MultipartFile;
import com.vanphuc.ministore.entity.ProductImage;

@Service
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<Product> findAll() {
        return productRepository.findAllByOrderByCreatedAtDesc();
    }

    public Page<Product> findAllPaged(int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        return productRepository.findAllByOrderByCreatedAtDesc(pageable);
    }

    public List<Product> findActiveProducts() {
        return productRepository.findByStatusOrderByCreatedAtDesc(ProductStatus.ACTIVE);
    }

    public List<Product> findActiveFirstPage(int size) {
        return productRepository.findActiveFirst(PageRequest.of(0, size));
    }

    public List<Product> findActiveAfter(Long lastId, int size) {
        return productRepository.findActiveBefore(lastId, PageRequest.of(0, size));
    }

    public Product findById(Long id) {
        return productRepository.findById(id)
                .orElseThrow(() -> new UserException("Không tìm thấy sản phẩm với ID: " + id));
    }

    @Transactional
    public Product save(Product product) {
        if (product.getStatus() == null) {
            product.setStatus(ProductStatus.ACTIVE);
        }
        return productRepository.save(product);
    }

    @Transactional
    public Product update(Long id, Product input) {
        Product product = findById(id);
        product.setName(input.getName());
        product.setDescription(input.getDescription());
        product.setPrice(input.getPrice());
        product.setStockQuantity(input.getStockQuantity());
        product.setImageUrl(input.getImageUrl());
        product.setStatus(input.getStatus());
        return product;
    }

    @Transactional
    public Product updateWithImages(Long id, Product input, MultipartFile[] imageFiles, List<Long> existingImageIds, List<Integer> existingImageOrders, FileStorageService fileStorageService) {
        Product product = update(id, input);
        
        List<ProductImage> currentImages = product.getImages();
        
        // Remove deleted images
        if (existingImageIds == null) {
            currentImages.clear();
        } else {
            currentImages.removeIf(img -> !existingImageIds.contains(img.getId()));
            
            // Update sort orders for existing images
            for (int i = 0; i < existingImageIds.size(); i++) {
                Long imageId = existingImageIds.get(i);
                Integer newOrder = existingImageOrders != null && i < existingImageOrders.size() ? existingImageOrders.get(i) : i;
                
                for (ProductImage img : currentImages) {
                    if (img.getId().equals(imageId)) {
                        img.setSortOrder(newOrder);
                        break;
                    }
                }
            }
        }
        
        // Add new images
        if (imageFiles != null) {
            int maxOrder = currentImages.stream().mapToInt(ProductImage::getSortOrder).max().orElse(-1);
            for (MultipartFile file : imageFiles) {
                if (!file.isEmpty()) {
                    String fileUrl = fileStorageService.storeFile(file);
                    maxOrder++;
                    currentImages.add(new ProductImage(fileUrl, maxOrder, product));
                }
            }
        }
        
        // Sort them before saving just to be neat
        currentImages.sort((img1, img2) -> img1.getSortOrder().compareTo(img2.getSortOrder()));
        
        // Update primary image URL for backward compatibility
        if (!currentImages.isEmpty()) {
            product.setImageUrl(currentImages.get(0).getImageUrl());
        } else {
            product.setImageUrl(input.getImageUrl()); // Keep manual input if exists and no uploaded images
        }
        
        return product;
    }

    @Transactional
    public void softDelete(Long id) {
        Product product = findById(id);
        product.setStatus(ProductStatus.INACTIVE);
    }
}
