package com.businessmgmt.controller;

import com.businessmgmt.model.Order;
import com.businessmgmt.service.OrderService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

/**
 * Order Controller
 * Handles CRUD operations for orders
 */
@Controller
@RequestMapping("/orders")
public class OrderController {
    
    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }
    
    /**
     * Get all orders
     */
    @GetMapping("")
    public String getAllOrders(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        List<Order> orders = orderService.getAllOrders();
        model.addAttribute("orders", orders);
        return "orders/list";
    }
    
    /**
     * Show add order form
     */
    @GetMapping("/add")
    public String showAddForm(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        model.addAttribute("order", new Order());
        return "orders/form";
    }
    
    /**
     * Create new order
     */
    @PostMapping("/save")
    public String saveOrder(@ModelAttribute Order order, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        try {
            orderService.createOrder(order);
            return "redirect:/orders";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "orders/form";
        }
    }
    
    /**
     * Show edit order form
     */
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        Optional<Order> order = orderService.getOrderById(id);
        if (order.isPresent()) {
            model.addAttribute("order", order.get());
            return "orders/form";
        }
        return "redirect:/orders";
    }
    
    /**
     * Update order
     */
    @PostMapping("/update")
    public String updateOrder(@ModelAttribute Order order, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        orderService.updateOrder(order);
        return "redirect:/orders";
    }
    
    /**
     * Delete order
     */
    @GetMapping("/delete/{id}")
    public String deleteOrder(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        orderService.deleteOrder(id);
        return "redirect:/orders";
    }
    
    /**
     * View pending orders
     */
    @GetMapping("/pending")
    public String getPendingOrders(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        List<Order> pendingOrders = orderService.getPendingOrders();
        model.addAttribute("orders", pendingOrders);
        return "orders/pending";
    }
}
