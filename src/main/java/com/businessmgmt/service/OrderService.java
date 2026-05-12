package com.businessmgmt.service;

import com.businessmgmt.dao.OrderRepository;
import com.businessmgmt.model.Order;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

/**
 * Order Service - Business Logic for Order Management
 */
@Service
@Transactional
public class OrderService {
    
    private final OrderRepository orderRepository;

    public OrderService(OrderRepository orderRepository) {
        this.orderRepository = orderRepository;
    }
    
    /**
     * Create a new order
     */
    public Order createOrder(Order order) {
        if (orderRepository.findByOrderNumber(order.getOrderNumber()).isPresent()) {
            throw new IllegalArgumentException("Order number already exists");
        }
        return orderRepository.save(order);
    }
    
    /**
     * Get order by ID
     */
    public Optional<Order> getOrderById(Long id) {
        return orderRepository.findById(id);
    }
    
    /**
     * Get order by order number
     */
    public Optional<Order> getOrderByNumber(String orderNumber) {
        return orderRepository.findByOrderNumber(orderNumber);
    }
    
    /**
     * Get all orders
     */
    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }
    
    /**
     * Get orders by customer ID
     */
    public List<Order> getOrdersByCustomerId(Long customerId) {
        return orderRepository.findByCustomerId(customerId);
    }
    
    /**
     * Get orders by status
     */
    public List<Order> getOrdersByStatus(String status) {
        return orderRepository.findByStatus(status);
    }
    
    /**
     * Get pending orders
     */
    public List<Order> getPendingOrders() {
        return orderRepository.findByStatus("PENDING");
    }
    
    /**
     * Get orders by date range
     */
    public List<Order> getOrdersByDateRange(LocalDate startDate, LocalDate endDate) {
        return orderRepository.findByOrderDateBetween(startDate, endDate);
    }
    
    /**
     * Update order
     */
    public Order updateOrder(Order order) {
        return orderRepository.save(order);
    }
    
    /**
     * Delete order by ID
     */
    public void deleteOrder(Long id) {
        orderRepository.deleteById(id);
    }
    
    /**
     * Calculate total revenue
     */
    public BigDecimal calculateTotalRevenue() {
        return orderRepository.findByStatus("DELIVERED").stream()
                .map(Order::getNetAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
    
    /**
     * Get total orders count
     */
    public Long getTotalOrderCount() {
        return orderRepository.count();
    }
    
    /**
     * Get pending orders count
     */
    public Long getPendingOrderCount() {
        return orderRepository.findByStatus("PENDING").stream().count();
    }
}
