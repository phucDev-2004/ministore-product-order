package com.vanphuc.ministore.controller;

import com.vanphuc.ministore.enums.OrderStatus;
import com.vanphuc.ministore.service.OrderService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.vanphuc.ministore.exception.UserException;

@Controller
@RequestMapping("/admin/orders")
public class AdminOrderController {

    private static final Logger log = LoggerFactory.getLogger(AdminOrderController.class);

    private final OrderService orderService;

    public AdminOrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping
    public String list(@RequestParam(defaultValue = "0") int page, Model model) {
        try {
            int size = 10;
            var orderPage = orderService.findAllPaged(page, size);
            model.addAttribute("orders", orderPage.getContent());
            model.addAttribute("currentPage", page);
            model.addAttribute("totalPages", orderPage.getTotalPages());
            model.addAttribute("totalElements", orderPage.getTotalElements());
            model.addAttribute("pageSize", size);
        } catch (Exception e) {
            log.error("System error when listing orders", e);
            model.addAttribute("errorMessage", "Đã xảy ra lỗi hệ thống khi tải danh sách đơn hàng.");
        }
        return "admin/order-list";
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        try {
            model.addAttribute("order", orderService.findById(id));
            model.addAttribute("statuses", OrderStatus.values());
        } catch (UserException e) {
            log.warn("User error when fetching order detail: {}", e.getMessage());
            model.addAttribute("errorMessage", e.getMessage());
        } catch (Exception e) {
            log.error("System error when fetching order detail", e);
            model.addAttribute("errorMessage", "Lỗi hệ thống");
        }
        return "admin/order-detail";
    }

    @PostMapping("/{id}/status")
    public String updateStatus(@PathVariable Long id,
                               @RequestParam OrderStatus status,
                               RedirectAttributes redirectAttributes) {
        try {
            orderService.updateStatus(id, status);
            redirectAttributes.addFlashAttribute("successMessage", "Trạng thái đơn hàng đã được cập nhật!");
        } catch (UserException e) {
            log.warn("User error when updating order status: {}", e.getMessage());
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        } catch (Exception e) {
            log.error("System error when updating order status", e);
            redirectAttributes.addFlashAttribute("errorMessage", "Đã xảy ra lỗi hệ thống khi cập nhật trạng thái.");
        }
        return "redirect:/admin/orders/" + id;
    }
}
