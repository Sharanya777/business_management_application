package com.businessmgmt.service;

import com.businessmgmt.dao.CustomerRepository;
import com.businessmgmt.model.Customer;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

/**
 * Customer Service - Business Logic for Customer Management
 */
@Service
@Transactional
public class CustomerService {
    
    private final CustomerRepository customerRepository;

    public CustomerService(CustomerRepository customerRepository) {
        this.customerRepository = customerRepository;
    }
    
    /**
     * Create a new customer
     */
    public Customer createCustomer(Customer customer) {
        if (customerRepository.findByCustomerId(customer.getCustomerId()).isPresent()) {
            throw new IllegalArgumentException("Customer ID already exists");
        }
        if (customerRepository.findByEmail(customer.getEmail()).isPresent()) {
            throw new IllegalArgumentException("Email already exists");
        }
        return customerRepository.save(customer);
    }
    
    /**
     * Get customer by ID
     */
    public Optional<Customer> getCustomerById(Long id) {
        return customerRepository.findById(id);
    }
    
    /**
     * Get customer by Customer ID
     */
    public Optional<Customer> getCustomerByCustomerId(String customerId) {
        return customerRepository.findByCustomerId(customerId);
    }
    
    /**
     * Get all customers
     */
    public List<Customer> getAllCustomers() {
        return customerRepository.findAll();
    }
    
    /**
     * Get customers by status
     */
    public List<Customer> getCustomersByStatus(String status) {
        return customerRepository.findByStatus(status);
    }
    
    /**
     * Get customers by type
     */
    public List<Customer> getCustomersByType(String customerType) {
        return customerRepository.findByCustomerType(customerType);
    }
    
    /**
     * Search customers by name
     */
    public List<Customer> searchCustomers(String name) {
        return customerRepository.findByNameContaining(name);
    }
    
    /**
     * Get customers by city
     */
    public List<Customer> getCustomersByCity(String city) {
        return customerRepository.findByCity(city);
    }
    
    /**
     * Update customer
     */
    public Customer updateCustomer(Customer customer) {
        return customerRepository.save(customer);
    }
    
    /**
     * Delete customer by ID
     */
    public void deleteCustomer(Long id) {
        customerRepository.deleteById(id);
    }
    
    /**
     * Get total customers count
     */
    public Long getTotalCustomerCount() {
        return customerRepository.count();
    }
    
    /**
     * Get active customers count
     */
    public Long getActiveCustomerCount() {
        return customerRepository.findByStatus("ACTIVE").stream().count();
    }
}
