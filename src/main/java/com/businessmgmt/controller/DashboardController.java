package com.businessmgmt.controller;

import com.businessmgmt.service.CustomerService;
import com.businessmgmt.service.EmployeeService;
import com.businessmgmt.service.OrderService;
import com.businessmgmt.service.ProductService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * Dashboard Controller
 * Handles dashboard and analytics views
 */
@Controller
@RequestMapping("/dashboard")
public class DashboardController {

    private final EmployeeService employeeService;
    private final OrderService orderService;
    private final ProductService productService;
    private final CustomerService customerService;

    public DashboardController(EmployeeService employeeService,
                               OrderService orderService,
                               ProductService productService,
                               CustomerService customerService) {
        this.employeeService = employeeService;
        this.orderService = orderService;
        this.productService = productService;
        this.customerService = customerService;
    }

    @GetMapping("")
    public String showDashboard(Model model, HttpSession session) {
        // Check if user is logged in
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }

        // Add dashboard statistics
        model.addAttribute("totalEmployees", employeeService.getTotalEmployeeCount());
        model.addAttribute("activeEmployees", employeeService.getActiveEmployeeCount());
        model.addAttribute("totalProducts", productService.getTotalProductCount());
        model.addAttribute("lowStockProducts", productService.getLowStockProducts().size());
        model.addAttribute("totalOrders", orderService.getTotalOrderCount());
        model.addAttribute("pendingOrders", orderService.getPendingOrderCount());
        model.addAttribute("totalCustomers", customerService.getTotalCustomerCount());
        model.addAttribute("activeCustomers", customerService.getActiveCustomerCount());
        model.addAttribute("totalRevenue", orderService.calculateTotalRevenue());

        return "dashboard";
    }
}
