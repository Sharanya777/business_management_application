package com.businessmgmt.controller;

import com.businessmgmt.model.Employee;
import com.businessmgmt.service.EmployeeService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

/**
 * Employee Controller
 * Handles CRUD operations for employees
 */
@Controller
@RequestMapping("/employees")
public class EmployeeController {
    
    private final EmployeeService employeeService;

    public EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }
    
    /**
     * Get all employees
     */
    @GetMapping("")
    public String getAllEmployees(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        List<Employee> employees = employeeService.getAllEmployees();
        model.addAttribute("employees", employees);
        return "employees/list";
    }
    
    /**
     * Show add employee form
     */
    @GetMapping("/add")
    public String showAddForm(Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        model.addAttribute("employee", new Employee());
        return "employees/form";
    }
    
    /**
     * Create new employee
     */
    @PostMapping("/save")
    public String saveEmployee(@ModelAttribute Employee employee, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        try {
            employeeService.createEmployee(employee);
            return "redirect:/employees";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "employees/form";
        }
    }
    
    /**
     * Show edit employee form
     */
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        Optional<Employee> employee = employeeService.getEmployeeById(id);
        if (employee.isPresent()) {
            model.addAttribute("employee", employee.get());
            return "employees/form";
        }
        return "redirect:/employees";
    }
    
    /**
     * Update employee
     */
    @PostMapping("/update")
    public String updateEmployee(@ModelAttribute Employee employee, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        employeeService.updateEmployee(employee);
        return "redirect:/employees";
    }
    
    /**
     * Delete employee
     */
    @GetMapping("/delete/{id}")
    public String deleteEmployee(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        employeeService.deleteEmployee(id);
        return "redirect:/employees";
    }
    
    /**
     * View employee details
     */
    @GetMapping("/{id}")
    public String viewEmployee(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }
        
        Optional<Employee> employee = employeeService.getEmployeeById(id);
        if (employee.isPresent()) {
            model.addAttribute("employee", employee.get());
            return "employees/detail";
        }
        return "redirect:/employees";
    }
}
