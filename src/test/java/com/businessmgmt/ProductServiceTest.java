package com.businessmgmt.service;

import com.businessmgmt.dao.ProductRepository;
import com.businessmgmt.model.Product;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

/**
 * Unit Tests for ProductService
 */
@ExtendWith(MockitoExtension.class)
public class ProductServiceTest {
    
    @Mock
    private ProductRepository productRepository;
    
    @InjectMocks
    private ProductService productService;
    
    private Product testProduct;
    
    @BeforeEach
    void setUp() {
        testProduct = new Product();
        testProduct.setId(1L);
        testProduct.setProductCode("PROD001");
        testProduct.setName("Test Product");
        testProduct.setDescription("A test product");
        testProduct.setCategory("Electronics");
        testProduct.setCostPrice(BigDecimal.valueOf(100));
        testProduct.setSellingPrice(BigDecimal.valueOf(150));
        testProduct.setQuantity(50);
        testProduct.setReorderLevel(10);
        testProduct.setStatus("ACTIVE");
    }
    
    @Test
    void testCreateProduct() {
        when(productRepository.save(any(Product.class))).thenReturn(testProduct);
        
        Product result = productService.createProduct(testProduct);
        
        assertNotNull(result);
        assertEquals("PROD001", result.getProductCode());
        assertEquals("Test Product", result.getName());
    }
    
    @Test
    void testGetProductById() {
        when(productRepository.findById(1L)).thenReturn(Optional.of(testProduct));
        
        Optional<Product> result = productService.getProductById(1L);
        
        assertTrue(result.isPresent());
        assertEquals("PROD001", result.get().getProductCode());
    }
    
    @Test
    void testGetProductByCode() {
        when(productRepository.findByProductCode("PROD001")).thenReturn(Optional.of(testProduct));
        
        Optional<Product> result = productService.getProductByCode("PROD001");
        
        assertTrue(result.isPresent());
        assertEquals("Test Product", result.get().getName());
    }
}
