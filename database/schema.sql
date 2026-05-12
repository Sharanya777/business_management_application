-- Business Management Database Schema
-- MySQL Database Creation Script

-- Drop existing database if it exists
DROP DATABASE IF EXISTS business_management_db;

-- Create database
CREATE DATABASE business_management_db;
USE business_management_db;

-- Create Users table
CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) NOT NULL DEFAULT 'USER' COMMENT 'ADMIN, USER, MANAGER',
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    last_login TIMESTAMP,
    profile_picture VARCHAR(500),
    department VARCHAR(255),
    phone VARCHAR(20),
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Employees table
CREATE TABLE employees (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    emp_id VARCHAR(50) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255),
    date_of_birth DATE,
    hire_date DATE NOT NULL,
    department VARCHAR(100),
    position VARCHAR(100),
    salary DECIMAL(12, 2),
    employment_type VARCHAR(50) COMMENT 'FULL_TIME, PART_TIME, CONTRACT',
    status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    profile_image VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    notes VARCHAR(500),
    INDEX idx_emp_id (emp_id),
    INDEX idx_department (department),
    INDEX idx_status (status),
    INDEX idx_position (position)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Customers table
CREATE TABLE customers (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    company_name VARCHAR(100),
    contact_person VARCHAR(20),
    customer_type VARCHAR(50) NOT NULL DEFAULT 'RETAIL' COMMENT 'RETAIL, WHOLESALE, CORPORATE',
    status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    notes VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    INDEX idx_customer_id (customer_id),
    INDEX idx_email (email),
    INDEX idx_status (status),
    INDEX idx_customer_type (customer_type),
    INDEX idx_city (city)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Products table
CREATE TABLE products (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    product_code VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description VARCHAR(500),
    category VARCHAR(100),
    cost_price DECIMAL(12, 2) NOT NULL,
    selling_price DECIMAL(12, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    supplier VARCHAR(100),
    status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    INDEX idx_product_code (product_code),
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_supplier (supplier)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Orders table
CREATE TABLE orders (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    order_date DATE NOT NULL,
    delivery_date DATE,
    total_amount DECIMAL(12, 2) NOT NULL,
    discount DECIMAL(12, 2) DEFAULT 0.00,
    net_amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING, CONFIRMED, SHIPPED, DELIVERED, CANCELLED',
    shipping_address VARCHAR(255),
    payment_method VARCHAR(50) COMMENT 'CASH, CARD, CHEQUE, ONLINE',
    payment_status VARCHAR(50) COMMENT 'PENDING, PAID, PARTIAL',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    notes VARCHAR(500),
    INDEX idx_order_number (order_number),
    INDEX idx_customer_id (customer_id),
    INDEX idx_order_date (order_date),
    INDEX idx_status (status),
    INDEX idx_payment_status (payment_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample data
-- Admin User
INSERT INTO users (username, password, email, first_name, last_name, role, is_active, department) 
VALUES ('admin', 'admin123', 'admin@businessmgmt.com', 'Admin', 'User', 'ADMIN', true, 'Administration');

-- Sample Employees
INSERT INTO employees (emp_id, first_name, last_name, email, phone, department, position, hire_date, salary, employment_type, status) 
VALUES 
('EMP001', 'John', 'Doe', 'john.doe@company.com', '555-1001', 'Sales', 'Sales Manager', '2023-01-15', 50000.00, 'FULL_TIME', 'ACTIVE'),
('EMP002', 'Jane', 'Smith', 'jane.smith@company.com', '555-1002', 'Operations', 'Operations Officer', '2023-02-20', 45000.00, 'FULL_TIME', 'ACTIVE'),
('EMP003', 'Bob', 'Johnson', 'bob.johnson@company.com', '555-1003', 'HR', 'HR Specialist', '2023-03-10', 40000.00, 'FULL_TIME', 'ACTIVE');

-- Sample Customers
INSERT INTO customers (customer_id, name, email, phone, city, state, customer_type, status) 
VALUES 
('CUST001', 'ABC Corporation', 'contact@abc.com', '555-2001', 'New York', 'NY', 'CORPORATE', 'ACTIVE'),
('CUST002', 'XYZ Retail Store', 'store@xyz.com', '555-2002', 'Los Angeles', 'CA', 'RETAIL', 'ACTIVE'),
('CUST003', 'Wholesale Traders', 'info@wholesale.com', '555-2003', 'Chicago', 'IL', 'WHOLESALE', 'ACTIVE');

-- Sample Products
INSERT INTO products (product_code, name, category, cost_price, selling_price, quantity, reorder_level, status) 
VALUES 
('PROD001', 'Product A', 'Electronics', 100.00, 150.00, 50, 10, 'ACTIVE'),
('PROD002', 'Product B', 'Electronics', 200.00, 300.00, 30, 15, 'ACTIVE'),
('PROD003', 'Product C', 'Office Supplies', 10.00, 20.00, 200, 50, 'ACTIVE');

-- Sample Orders
INSERT INTO orders (order_number, customer_id, order_date, total_amount, discount, net_amount, status, payment_status) 
VALUES 
('ORD001', 1, '2024-01-01', 1000.00, 50.00, 950.00, 'DELIVERED', 'PAID'),
('ORD002', 2, '2024-01-05', 2000.00, 100.00, 1900.00, 'PENDING', 'PARTIAL'),
('ORD003', 3, '2024-01-10', 500.00, 0.00, 500.00, 'CONFIRMED', 'PENDING');

-- Additional Sample Employees (10 more)
INSERT INTO employees (emp_id, first_name, last_name, email, phone, department, position, hire_date, salary, employment_type, status)
VALUES
('EMP004', 'Alice', 'Williams', 'alice.williams@company.com', '555-1004', 'Finance', 'Accountant', '2023-04-01', 42000.00, 'FULL_TIME', 'ACTIVE'),
('EMP005', 'Michael', 'Brown', 'michael.brown@company.com', '555-1005', 'IT', 'Developer', '2023-05-12', 55000.00, 'FULL_TIME', 'ACTIVE'),
('EMP006', 'Emily', 'Davis', 'emily.davis@company.com', '555-1006', 'Sales', 'Sales Executive', '2023-06-20', 38000.00, 'FULL_TIME', 'ACTIVE'),
('EMP007', 'Daniel', 'Miller', 'daniel.miller@company.com', '555-1007', 'Operations', 'Operations Analyst', '2023-07-15', 41000.00, 'FULL_TIME', 'ACTIVE'),
('EMP008', 'Olivia', 'Wilson', 'olivia.wilson@company.com', '555-1008', 'HR', 'Recruiter', '2023-08-01', 39000.00, 'FULL_TIME', 'ACTIVE'),
('EMP009', 'James', 'Moore', 'james.moore@company.com', '555-1009', 'Support', 'Support Engineer', '2023-08-20', 36000.00, 'FULL_TIME', 'ACTIVE'),
('EMP010', 'Sophia', 'Taylor', 'sophia.taylor@company.com', '555-1010', 'Marketing', 'Marketing Coordinator', '2023-09-05', 35000.00, 'FULL_TIME', 'ACTIVE'),
('EMP011', 'William', 'Anderson', 'william.anderson@company.com', '555-1011', 'Logistics', 'Logistics Manager', '2023-09-20', 48000.00, 'FULL_TIME', 'ACTIVE'),
('EMP012', 'Isabella', 'Thomas', 'isabella.thomas@company.com', '555-1012', 'Purchasing', 'Purchasing Agent', '2023-10-01', 37000.00, 'FULL_TIME', 'ACTIVE'),
('EMP013', 'Henry', 'Jackson', 'henry.jackson@company.com', '555-1013', 'QA', 'QA Analyst', '2023-10-15', 39000.00, 'FULL_TIME', 'ACTIVE');

-- Additional Sample Customers (10 more)
INSERT INTO customers (customer_id, name, email, phone, city, state, customer_type, status)
VALUES
('CUST004', 'Delta Supplies', 'sales@deltasupplies.com', '555-2004', 'Houston', 'TX', 'WHOLESALE', 'ACTIVE'),
('CUST005', 'Global Traders', 'contact@globaltraders.com', '555-2005', 'Phoenix', 'AZ', 'CORPORATE', 'ACTIVE'),
('CUST006', 'Fresh Mart', 'hello@freshmart.com', '555-2006', 'Philadelphia', 'PA', 'RETAIL', 'ACTIVE'),
('CUST007', 'OfficeHub', 'support@officehub.com', '555-2007', 'San Antonio', 'TX', 'RETAIL', 'ACTIVE'),
('CUST008', 'Metro Wholesale', 'inquiries@metrowholesale.com', '555-2008', 'San Diego', 'CA', 'WHOLESALE', 'ACTIVE'),
('CUST009', 'Corner Store', 'owner@cornerstore.com', '555-2009', 'Dallas', 'TX', 'RETAIL', 'ACTIVE'),
('CUST010', 'Prime Industries', 'info@primeindustries.com', '555-2010', 'San Jose', 'CA', 'CORPORATE', 'ACTIVE'),
('CUST011', 'Urban Retailers', 'sales@urbanretailers.com', '555-2011', 'Austin', 'TX', 'RETAIL', 'ACTIVE'),
('CUST012', 'BulkBuyers Inc', 'orders@bulkbuyers.com', '555-2012', 'Jacksonville', 'FL', 'WHOLESALE', 'ACTIVE'),
('CUST013', 'Neighborhood Goods', 'contact@neighborhoodgoods.com', '555-2013', 'Fort Worth', 'TX', 'RETAIL', 'ACTIVE');

-- Additional Sample Orders (10 more) - referencing new customers (ids will be 4..13)
INSERT INTO orders (order_number, customer_id, order_date, total_amount, discount, net_amount, status, payment_status)
VALUES
('ORD004', 4, '2024-02-01', 1500.00, 0.00, 1500.00, 'CONFIRMED', 'PENDING'),
('ORD005', 5, '2024-02-05', 2500.00, 100.00, 2400.00, 'PENDING', 'PARTIAL'),
('ORD006', 6, '2024-02-10', 300.00, 0.00, 300.00, 'DELIVERED', 'PAID'),
('ORD007', 7, '2024-02-12', 750.00, 25.00, 725.00, 'SHIPPED', 'PAID'),
('ORD008', 8, '2024-02-15', 1200.00, 50.00, 1150.00, 'CONFIRMED', 'PENDING'),
('ORD009', 9, '2024-02-18', 980.00, 0.00, 980.00, 'PENDING', 'PENDING'),
('ORD010', 10, '2024-02-20', 4300.00, 200.00, 4100.00, 'CONFIRMED', 'PARTIAL'),
('ORD011', 11, '2024-02-25', 150.00, 0.00, 150.00, 'DELIVERED', 'PAID'),
('ORD012', 12, '2024-02-28', 675.00, 15.00, 660.00, 'SHIPPED', 'PAID'),
('ORD013', 13, '2024-03-01', 2150.00, 75.00, 2075.00, 'PENDING', 'PENDING');
-- Create indexes for better performance
CREATE INDEX idx_emp_hire_date ON employees(hire_date);
CREATE INDEX idx_order_created_date ON orders(created_at);
CREATE INDEX idx_product_quantity ON products(quantity);

-- Add constraints
ALTER TABLE orders ADD CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(id);

COMMIT;
