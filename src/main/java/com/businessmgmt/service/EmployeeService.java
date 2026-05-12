package com.businessmgmt.service;

import com.businessmgmt.dao.EmployeeRepository;
import com.businessmgmt.model.Employee;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

/**
 * Employee Service - Business Logic for Employee Management
 */
@Service
@Transactional
public class EmployeeService {
    
    private final EmployeeRepository employeeRepository;

    public EmployeeService(EmployeeRepository employeeRepository) {
        this.employeeRepository = employeeRepository;
    }
    
    /**
     * Create a new employee
     */
    public Employee createEmployee(Employee employee) {
        if (employeeRepository.findByEmpId(employee.getEmpId()).isPresent()) {
            throw new IllegalArgumentException("Employee ID already exists");
        }
        if (employeeRepository.findByEmail(employee.getEmail()).isPresent()) {
            throw new IllegalArgumentException("Email already exists");
        }
        return employeeRepository.save(employee);
    }
    
    /**
     * Get employee by ID
     */
    public Optional<Employee> getEmployeeById(Long id) {
        return employeeRepository.findById(id);
    }
    
    /**
     * Get employee by Employee ID
     */
    public Optional<Employee> getEmployeeByEmpId(String empId) {
        return employeeRepository.findByEmpId(empId);
    }
    
    /**
     * Get all employees
     */
    public List<Employee> getAllEmployees() {
        return employeeRepository.findAll();
    }
    
    /**
     * Get employees by department
     */
    public List<Employee> getEmployeesByDepartment(String department) {
        return employeeRepository.findByDepartment(department);
    }
    
    /**
     * Get employees by status
     */
    public List<Employee> getEmployeesByStatus(String status) {
        return employeeRepository.findByStatus(status);
    }
    
    /**
     * Get employees by position
     */
    public List<Employee> getEmployeesByPosition(String position) {
        return employeeRepository.findByPosition(position);
    }
    
    /**
     * Update employee
     */
    public Employee updateEmployee(Employee employee) {
        return employeeRepository.save(employee);
    }
    
    /**
     * Delete employee by ID
     */
    public void deleteEmployee(Long id) {
        employeeRepository.deleteById(id);
    }
    
    /**
     * Get total employees count
     */
    public Long getTotalEmployeeCount() {
        return employeeRepository.count();
    }
    
    /**
     * Get active employees count
     */
    public Long getActiveEmployeeCount() {
        return employeeRepository.findByStatus("ACTIVE").stream().count();
    }
}
