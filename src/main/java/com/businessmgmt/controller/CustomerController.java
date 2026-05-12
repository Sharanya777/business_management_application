package com.businessmgmt.controller;

import com.businessmgmt.model.Customer;
import com.businessmgmt.service.CustomerService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

/**
 * Customer Controller
 * Handles CRUD operations for customers
 */
@Controller
@RequestMapping("/customers")
public class CustomerController {
    
    private final CustomerService customerService;

    public CustomerController(CustomerService customerService) {
        this.customerService = customerService;
    }
    
    /**
     * Get all customers
     */
    @GetMapping("")
    public String getAllCustomers(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        List<Customer> customers = customerService.getAllCustomers();
        return "customers/list";
    }
    
    /**
     * Show add customer form
     */
    @GetMapping("/add")
    public String showAddForm(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        model.addAttribute("customer", new Customer());
        return "customers/form";
    }
    
    /**
     * Create new customer
     */
    @PostMapping("/save")
    public String saveCustomer(@ModelAttribute Customer customer, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        try {
            customerService.createCustomer(customer);
            return "redirect:/customers";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "customers/form";
        }
    }
    
    /**
     * Show edit customer form
     */
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        Optional<Customer> customer = customerService.getCustomerById(id);
        if (customer.isPresent()) {
            model.addAttribute("customer", customer.get());
            return "customers/form";
        }
        return "redirect:/customers";
    }
    
    /**
     * Update customer
     */
    @PostMapping("/update")
    public String updateCustomer(@ModelAttribute Customer customer, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        customerService.updateCustomer(customer);
        return "redirect:/customers";
    }
    
    /**
     * Delete customer
     */
    @GetMapping("/delete/{id}")
    public String deleteCustomer(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        customerService.deleteCustomer(id);
        return "redirect:/customers";
    }
}
