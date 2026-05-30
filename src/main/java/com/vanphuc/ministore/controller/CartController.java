package com.vanphuc.ministore.controller;

import com.vanphuc.ministore.dto.CartItemView;
import com.vanphuc.ministore.entity.CustomerOrder;
import com.vanphuc.ministore.service.CartService;
import com.vanphuc.ministore.service.OrderService;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Map;
import com.vanphuc.ministore.exception.UserException;

@Controller
public class CartController {

    private static final Logger log = LoggerFactory.getLogger(CartController.class);
    private static final String CART_SESSION_KEY = "cart";

    private final CartService cartService;
    private final OrderService orderService;

    public CartController(CartService cartService, OrderService orderService) {
        this.cartService = cartService;
        this.orderService = orderService;
    }

    @PostMapping("/cart/add")
    public String addToCart(@RequestParam Long productId,
                            @RequestParam(defaultValue = "1") Integer quantity,
                            @RequestParam(required = false, defaultValue = "add") String action,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        try {
            Map<Long, Integer> cart = getCart(session);
            cartService.addToCart(cart, productId, quantity);
            if ("buy".equals(action)) {
                return "redirect:/checkout";
            }
            redirectAttributes.addFlashAttribute("successMessage", "Đã thêm sản phẩm vào giỏ hàng");
        } catch (UserException ex) {
            log.warn("User error when adding to cart: {}", ex.getMessage());
            redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
        } catch (Exception ex) {
            log.error("System error when adding to cart", ex);
            redirectAttributes.addFlashAttribute("errorMessage", "Đã xảy ra lỗi hệ thống, vui lòng thử lại sau.");
        }
        return "redirect:/products";
    }

    @GetMapping("/cart")
    public String cart(HttpSession session, Model model) {
        addCartModel(session, model);
        return "user/cart";
    }

    @PostMapping("/cart/update")
    public String updateCart(@RequestParam Long productId,
                             @RequestParam Integer quantity,
                             HttpSession session,
                             RedirectAttributes redirectAttributes) {
        try {
            Map<Long, Integer> cart = getCart(session);
            cartService.updateQuantity(cart, productId, quantity);
            redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật giỏ hàng");
        } catch (UserException ex) {
            log.warn("User error when updating cart: {}", ex.getMessage());
            redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
        } catch (Exception ex) {
            log.error("System error when updating cart", ex);
            redirectAttributes.addFlashAttribute("errorMessage", "Đã xảy ra lỗi hệ thống, vui lòng thử lại sau.");
        }
        return "redirect:/cart";
    }

    @PostMapping("/cart/remove")
    public String removeItem(@RequestParam Long productId,
                             @RequestParam(required = false, defaultValue = "cart") String source,
                             HttpSession session,
                             RedirectAttributes redirectAttributes) {
        Map<Long, Integer> cart = getCart(session);
        try {
            cartService.removeItem(cart, productId);
            redirectAttributes.addFlashAttribute("successMessage", "Đã xóa sản phẩm khỏi giỏ hàng");
        } catch (Exception ex) {
            log.error("System error when removing item", ex);
            redirectAttributes.addFlashAttribute("errorMessage", "Đã xảy ra lỗi hệ thống");
        }
        if ("checkout".equals(source)) {
            return "redirect:/checkout";
        }
        return "redirect:/cart";
    }

    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model) {
        addCartModel(session, model);
        return "user/checkout";
    }

    @PostMapping("/checkout")
    public String placeOrder(@RequestParam String customerName,
                             @RequestParam String phone,
                             @RequestParam String address,
                             @RequestParam(required = false) String note,
                             HttpSession session,
                             Model model,
                             RedirectAttributes redirectAttributes) {
        try {
            Map<Long, Integer> cart = getCart(session);
            CustomerOrder order = orderService.createOrder(customerName, phone, address, note, cart);
            session.removeAttribute(CART_SESSION_KEY);
            return "redirect:/orders/success/" + order.getId();
        } catch (UserException ex) {
            log.warn("User error when placing order: {}", ex.getMessage());
            addCartModel(session, model);
            model.addAttribute("errorMessage", ex.getMessage());
            return "user/checkout";
        } catch (Exception ex) {
            log.error("System error when placing order", ex);
            addCartModel(session, model);
            model.addAttribute("errorMessage", "Lỗi hệ thống khi đặt hàng");
            return "user/checkout";
        }
    }

    @GetMapping("/orders/success/{orderId}")
    public String success(@PathVariable Long orderId, Model model) {
        model.addAttribute("order", orderService.findById(orderId));
        return "user/order-success";
    }

    @GetMapping("/order/lookup")
    public String orderLookupForm() {
        return "user/order-lookup";
    }

    @GetMapping("/order/detail")
    public String orderDetail(@RequestParam Long id,
                              @RequestParam(required = false) String phone,
                              Model model,
                              RedirectAttributes redirectAttributes) {
        try {
            CustomerOrder order = orderService.findById(id);
            // Optionally check phone if provided
            if (phone != null && !phone.isEmpty() && !phone.equals(order.getPhone())) {
                redirectAttributes.addFlashAttribute("errorMessage", "Số điện thoại không khớp với đơn hàng.");
                return "redirect:/order/lookup";
            }
            model.addAttribute("order", order);
            return "user/order-detail";
        } catch (UserException ex) {
            redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
            return "redirect:/order/lookup";
        } catch (Exception ex) {
            log.error("System error when looking up order", ex);
            redirectAttributes.addFlashAttribute("errorMessage", "Không tìm thấy đơn hàng hoặc có lỗi hệ thống.");
            return "redirect:/order/lookup";
        }
    }

    @SuppressWarnings("unchecked")
    private Map<Long, Integer> getCart(HttpSession session) {
        Object cartObject = session.getAttribute(CART_SESSION_KEY);
        if (cartObject instanceof Map) {
            return (Map<Long, Integer>) cartObject;
        }
        Map<Long, Integer> cart = cartService.createEmptyCart();
        session.setAttribute(CART_SESSION_KEY, cart);
        return cart;
    }

    private void addCartModel(HttpSession session, Model model) {
        Map<Long, Integer> cart = getCart(session);
        List<CartItemView> items = cartService.toCartItemViews(cart);
        model.addAttribute("items", items);
        model.addAttribute("total", cartService.calculateTotal(items));
        int totalQuantity = items.stream().mapToInt(CartItemView::getQuantity).sum();
        model.addAttribute("totalQuantity", totalQuantity);
    }
}
