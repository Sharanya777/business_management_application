package com.businessmgmt.service;

import com.businessmgmt.dao.CustomerRepository;
import com.businessmgmt.model.Customer;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

/**
 * Unit Tests for CustomerService
 */
@ExtendWith(MockitoExtension.class)
public class CustomerServiceTest {
    
    @Mock
    private CustomerRepository customerRepository;
    
    @InjectMocks
    private CustomerService customerService;
    
    private Customer testCustomer;
    
    @BeforeEach
    void setUp() {
        testCustomer = new Customer();
        testCustomer.setId(1L);
        testCustomer.setCustomerId("CUST001");
        testCustomer.setName("ABC Corporation");
        testCustomer.setEmail("contact@abc.com");
        testCustomer.setPhone("555-2001");
        testCustomer.setCity("New York");
        testCustomer.setState("NY");
        testCustomer.setCustomerType("CORPORATE");
        testCustomer.setStatus("ACTIVE");
    }
    
    @Test
    void testCreateCustomer() {
        when(customerRepository.save(any(Customer.class))).thenReturn(testCustomer);
        
        Customer result = customerService.createCustomer(testCustomer);
        
        assertNotNull(result);
        assertEquals("CUST001", result.getCustomerId());
        assertEquals("ABC Corporation", result.getName());
    }
    
    @Test
    void testGetCustomerById() {
        when(customerRepository.findById(1L)).thenReturn(Optional.of(testCustomer));
        
        Optional<Customer> result = customerService.getCustomerById(1L);
        
        assertTrue(result.isPresent());
        assertEquals("CUST001", result.get().getCustomerId());
    }
    
    @Test
    void testGetCustomerByCustomerId() {
        when(customerRepository.findByCustomerId("CUST001")).thenReturn(Optional.of(testCustomer));
        
        Optional<Customer> result = customerService.getCustomerByCustomerId("CUST001");
        
        assertTrue(result.isPresent());
        assertEquals("ABC Corporation", result.get().getName());
    }
}
