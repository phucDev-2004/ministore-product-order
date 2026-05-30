package com.vanphuc.ministore.controller;

import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.enums.ProductStatus;
import com.vanphuc.ministore.service.ProductService;
import jakarta.validation.Valid;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.vanphuc.ministore.exception.UserException;
import com.vanphuc.ministore.entity.ProductImage;
import com.vanphuc.ministore.service.FileStorageService;

import java.util.ArrayList;
import java.util.List;
import com.vanphuc.ministore.exception.UserException;

@Controller
@RequestMapping("/admin/products")
public class AdminProductController {

    private static final Logger log = LoggerFactory.getLogger(AdminProductController.class);
    
    private final ProductService productService;
    private final FileStorageService fileStorageService;

    public AdminProductController(ProductService productService, FileStorageService fileStorageService) {
        this.productService = productService;
        this.fileStorageService = fileStorageService;
    }

    @GetMapping
    public String list(@RequestParam(defaultValue = "0") int page, Model model) {
        try {
            int size = 10;
            Page<Product> productPage = productService.findAllPaged(page, size);
            model.addAttribute("products", productPage.getContent());
            model.addAttribute("currentPage", page);
            model.addAttribute("totalPages", productPage.getTotalPages());
            model.addAttribute("totalElements", productPage.getTotalElements());
            model.addAttribute("pageSize", size);
        } catch (Exception e) {
            log.error("System error when listing products", e);
            model.addAttribute("errorMessage", "Đã xảy ra lỗi hệ thống khi tải danh sách sản phẩm.");
        }
        return "admin/product-list";
    }

    // Removed obsolete createForm method

    @PostMapping
    public String create(@Valid @ModelAttribute Product product,
                         BindingResult bindingResult,
                         @RequestParam(value = "imageFiles", required = false) MultipartFile[] imageFiles,
                         Model model,
                         RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("statuses", ProductStatus.values());
            model.addAttribute("pageTitle", "Thêm Sản Phẩm Mới");
            return "admin/product-form";
        }
        try {
            List<ProductImage> productImages = new ArrayList<>();
            if (imageFiles != null) {
                for (int i = 0; i < imageFiles.length; i++) {
                    MultipartFile file = imageFiles[i];
                    if (!file.isEmpty()) {
                        String fileUrl = fileStorageService.storeFile(file);
                        productImages.add(new ProductImage(fileUrl, i, product));
                    }
                }
            }
            product.setImages(productImages);
            if (!productImages.isEmpty()) {
                product.setImageUrl(productImages.get(0).getImageUrl());
            }
            
            productService.save(product);
            redirectAttributes.addFlashAttribute("successMessage", "Sản phẩm đã được thêm thành công!");
        } catch (UserException e) {
            log.warn("User error when creating product: {}", e.getMessage());
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("statuses", ProductStatus.values());
            model.addAttribute("pageTitle", "Thêm Sản Phẩm Mới");
            return "admin/product-form";
        } catch (Exception e) {
            log.error("System error when creating product", e);
            model.addAttribute("errorMessage", "Đã xảy ra lỗi hệ thống khi thêm sản phẩm.");
            model.addAttribute("statuses", ProductStatus.values());
            model.addAttribute("pageTitle", "Thêm Sản Phẩm Mới");
            return "admin/product-form";
        }
        return "redirect:/admin/products";
    }

    // Removed obsolete detail and editForm methods

    @PostMapping("/{id}/edit")
    public String update(@PathVariable Long id,
                         @Valid @ModelAttribute Product product,
                         BindingResult bindingResult,
                         @RequestParam(value = "imageFiles", required = false) MultipartFile[] imageFiles,
                         @RequestParam(value = "existingImageIds", required = false) List<Long> existingImageIds,
                         @RequestParam(value = "existingImageOrders", required = false) List<Integer> existingImageOrders,
                         Model model,
                         RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            product.setId(id);
            model.addAttribute("statuses", ProductStatus.values());
            model.addAttribute("pageTitle", "Chỉnh Sửa Sản Phẩm");
            return "admin/product-form";
        }
        try {
            // Processing logic happens inside ProductService to manage images properly
            productService.updateWithImages(id, product, imageFiles, existingImageIds, existingImageOrders, fileStorageService);
            redirectAttributes.addFlashAttribute("successMessage", "Sản phẩm đã được cập nhật thành công!");
        } catch (UserException e) {
            log.warn("User error when updating product: {}", e.getMessage());
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("statuses", ProductStatus.values());
            model.addAttribute("pageTitle", "Chỉnh Sửa Sản Phẩm");
            return "admin/product-form";
        } catch (Exception e) {
            log.error("System error when updating product", e);
            model.addAttribute("errorMessage", "Đã xảy ra lỗi hệ thống khi cập nhật sản phẩm.");
            model.addAttribute("statuses", ProductStatus.values());
            model.addAttribute("pageTitle", "Chỉnh Sửa Sản Phẩm");
            return "admin/product-form";
        }
        return "redirect:/admin/products";
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            productService.softDelete(id);
            redirectAttributes.addFlashAttribute("successMessage", "Sản phẩm đã được vô hiệu hóa thành công!");
        } catch (UserException e) {
            log.warn("User error when deleting product: {}", e.getMessage());
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        } catch (Exception e) {
            log.error("System error when deleting product", e);
            redirectAttributes.addFlashAttribute("errorMessage", "Đã xảy ra lỗi hệ thống khi vô hiệu hóa sản phẩm.");
        }
        return "redirect:/admin/products";
    }
}
