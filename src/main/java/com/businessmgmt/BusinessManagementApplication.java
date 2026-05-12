package com.businessmgmt;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

/**
 * Main Spring Boot Application Entry Point
 * Production-grade Business Management Web Application
 */
@SpringBootApplication
@ComponentScan(basePackages = {"com.businessmgmt"})
public class BusinessManagementApplication {

    public static void main(String[] args) {
        SpringApplication.run(BusinessManagementApplication.class, args);
        System.out.println("=======================================================");
        System.out.println("Business Management Web Application Started Successfully");
        System.out.println("Access the application at: http://localhost:8080/business-app");
        System.out.println("=======================================================");
    }
}
