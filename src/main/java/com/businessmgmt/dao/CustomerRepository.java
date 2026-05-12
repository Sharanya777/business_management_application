package com.businessmgmt.dao;

import com.businessmgmt.model.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;

/**
 * Customer Repository - Data Access Object for Customer Entity
 */
@Repository
public interface CustomerRepository extends JpaRepository<Customer, Long> {
    Optional<Customer> findByCustomerId(String customerId);
    Optional<Customer> findByEmail(String email);
    List<Customer> findByStatus(String status);
    List<Customer> findByCustomerType(String customerType);
    List<Customer> findByNameContaining(String name);
    List<Customer> findByCity(String city);
}
