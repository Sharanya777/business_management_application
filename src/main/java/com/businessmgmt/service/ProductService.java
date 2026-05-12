package com.businessmgmt.service;

import com.businessmgmt.dao.ProductRepository;
import com.businessmgmt.model.Product;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

/**
 * Product Service - Business Logic for Product Management
 */
@Service
@Transactional
public class ProductService {
    
    private final ProductRepository productRepository;

    // Constructor (replaces Lombok @RequiredArgsConstructor)
    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }
    
    /**
     * Create a new product
     */
    public Product createProduct(Product product) {
        if (productRepository.findByProductCode(product.getProductCode()).isPresent()) {
            throw new IllegalArgumentException("Product code already exists");
        }
        return productRepository.save(product);
    }
    
    /**
     * Get product by ID
     */
    public Optional<Product> getProductById(Long id) {
        return productRepository.findById(id);
    }
    
    /**
     * Get product by code
     */
    public Optional<Product> getProductByCode(String productCode) {
        return productRepository.findByProductCode(productCode);
    }
    
    /**
     * Get all products
     */
    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }
    
    /**
     * Get products by category
     */
    public List<Product> getProductsByCategory(String category) {
        return productRepository.findByCategory(category);
    }
    
    /**
     * Get products by status
     */
    public List<Product> getProductsByStatus(String status) {
        return productRepository.findByStatus(status);
    }
    
    /**
     * Get active products
     */
    public List<Product> getActiveProducts() {
        return productRepository.findByStatus("ACTIVE");
    }
    
    /**
     * Search products by name
     */
    public List<Product> searchProducts(String name) {
        return productRepository.findByNameContaining(name);
    }
    
    /**
     * Update product
     */
    public Product updateProduct(Product product) {
        return productRepository.save(product);
    }
    
    /**
     * Delete product by ID
     */
    public void deleteProduct(Long id) {
        productRepository.deleteById(id);
    }
    
    /**
     * Update product quantity
     */
    public Product updateProductQuantity(Long id, Integer quantity) {
        Optional<Product> product = productRepository.findById(id);
        if (product.isPresent()) {
            Product p = product.get();
            p.setQuantity(quantity);
            return productRepository.save(p);
        }
        throw new IllegalArgumentException("Product not found");
    }
    
    /**
     * Get low stock products
     */
    public List<Product> getLowStockProducts() {
        return productRepository.findAll().stream()
                .filter(p -> p.getQuantity() <= p.getReorderLevel())
                .toList();
    }
    
    /**
     * Get total products count
     */
    public Long getTotalProductCount() {
        return productRepository.count();
    }
}
