package com.businessmgmt.dao;

import com.businessmgmt.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;

/**
 * Product Repository - Data Access Object for Product Entity
 */
@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    Optional<Product> findByProductCode(String productCode);
    List<Product> findByCategory(String category);
    List<Product> findByStatus(String status);
    List<Product> findBySupplier(String supplier);
    List<Product> findByNameContaining(String name);
}
