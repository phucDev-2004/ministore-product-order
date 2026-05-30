package com.vanphuc.ministore.controller;

import com.vanphuc.ministore.entity.Product;
import com.vanphuc.ministore.service.ProductService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import com.vanphuc.ministore.exception.UserException;

@Controller
public class ProductController {

    private static final Logger log = LoggerFactory.getLogger(ProductController.class);
    private static final int PAGE_SIZE = 12;
    private final ProductService productService;

    public ProductController(ProductService productService) {
        this.productService = productService;
    }

    // Trang đầu tiên: cursor-based, lấy 12 sản phẩm mới nhất
    @GetMapping("/products")
    public String list(Model model) {
        try {
            List<Product> products = productService.findActiveFirstPage(PAGE_SIZE);
            model.addAttribute("products", products);
            Long lastId = products.isEmpty() ? null : products.get(products.size() - 1).getId();
            model.addAttribute("lastId", lastId);
            model.addAttribute("hasMore", products.size() == PAGE_SIZE);
        } catch (Exception e) {
            log.error("System error when loading products", e);
            model.addAttribute("errorMessage", "Đã xảy ra lỗi hệ thống khi tải sản phẩm.");
        }
        return "user/product-list";
    }

    // AJAX endpoint: cursor-based load more
    @GetMapping("/products/more")
    @ResponseBody
    public Map<String, Object> loadMore(@RequestParam Long lastId) {
        Map<String, Object> result = new HashMap<>();
        try {
            List<Product> products = productService.findActiveAfter(lastId, PAGE_SIZE);
            result.put("products", products);
            result.put("hasMore", products.size() == PAGE_SIZE);
            result.put("lastId", products.isEmpty() ? null : products.get(products.size() - 1).getId());
        } catch (Exception e) {
            log.error("System error when loading more products", e);
            result.put("error", "Lỗi hệ thống");
        }
        return result;
    }
}
