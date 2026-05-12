package com.businessmgmt.controller;

import com.businessmgmt.model.Product;
import com.businessmgmt.service.ProductService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

/**
 * Product Controller
 * Handles CRUD operations for products
 */
@Controller
@RequestMapping("/products")
public class ProductController {
    
    private final ProductService productService;

    public ProductController(ProductService productService) {
        this.productService = productService;
    }
    
    /**
     * Get all products
     */
    @GetMapping("")
    public String getAllProducts(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        List<Product> products = productService.getAllProducts();
        model.addAttribute("products", products);
        return "products/list";
    }
    
    /**
     * Show add product form
     */
    @GetMapping("/add")
    public String showAddForm(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        model.addAttribute("product", new Product());
        return "products/form";
    }
    
    /**
     * Create new product
     */
    @PostMapping("/save")
    public String saveProduct(@ModelAttribute Product product, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        try {
            productService.createProduct(product);
            return "redirect:/products";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "products/form";
        }
    }
    
    /**
     * Show edit product form
     */
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        Optional<Product> product = productService.getProductById(id);
        if (product.isPresent()) {
            model.addAttribute("product", product.get());
            return "products/form";
        }
        return "redirect:/products";
    }
    
    /**
     * Update product
     */
    @PostMapping("/update")
    public String updateProduct(@ModelAttribute Product product, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        productService.updateProduct(product);
        return "redirect:/products";
    }
    
    /**
     * Delete product
     */
    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        productService.deleteProduct(id);
        return "redirect:/products";
    }
    
    /**
     * View low stock products
     */
    @GetMapping("/low-stock")
    public String getLowStockProducts(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        List<Product> lowStockProducts = productService.getLowStockProducts();
        model.addAttribute("products", lowStockProducts);
        return "products/low-stock";
    }
}
