package com.businessmgmt.service;

import com.businessmgmt.dao.EmployeeRepository;
import com.businessmgmt.model.Employee;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

/**
 * Unit Tests for EmployeeService
 */
@ExtendWith(MockitoExtension.class)
public class EmployeeServiceTest {
    
    @Mock
    private EmployeeRepository employeeRepository;
    
    @InjectMocks
    private EmployeeService employeeService;
    
    private Employee testEmployee;
    
    @BeforeEach
    void setUp() {
        testEmployee = new Employee();
        testEmployee.setId(1L);
        testEmployee.setEmpId("EMP001");
        testEmployee.setFirstName("John");
        testEmployee.setLastName("Doe");
        testEmployee.setEmail("john@example.com");
        testEmployee.setPhone("555-1234");
        testEmployee.setDepartment("Sales");
        testEmployee.setPosition("Manager");
        testEmployee.setSalary(BigDecimal.valueOf(50000));
        testEmployee.setHireDate(LocalDate.now());
        testEmployee.setStatus("ACTIVE");
    }
    
    @Test
    void testCreateEmployee() {
        when(employeeRepository.save(any(Employee.class))).thenReturn(testEmployee);
        
        Employee result = employeeService.createEmployee(testEmployee);
        
        assertNotNull(result);
        assertEquals("EMP001", result.getEmpId());
        assertEquals("John", result.getFirstName());
    }
    
    @Test
    void testGetEmployeeById() {
        when(employeeRepository.findById(1L)).thenReturn(Optional.of(testEmployee));
        
        Optional<Employee> result = employeeService.getEmployeeById(1L);
        
        assertTrue(result.isPresent());
        assertEquals("EMP001", result.get().getEmpId());
    }
    
    @Test
    void testGetEmployeeByEmpId() {
        when(employeeRepository.findByEmpId("EMP001")).thenReturn(Optional.of(testEmployee));
        
        Optional<Employee> result = employeeService.getEmployeeByEmpId("EMP001");
        
        assertTrue(result.isPresent());
        assertEquals("John", result.get().getFirstName());
    }
}
