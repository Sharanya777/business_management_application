<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Business Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .navbar-brand {
            font-weight: 600;
            font-size: 20px;
            color: white !important;
        }
        
        .sidebar {
            min-height: calc(100vh - 56px);
            background-color: #2c3e50;
            padding: 20px 0;
            position: fixed;
            left: 0;
            top: 56px;
            width: 250px;
            overflow-y: auto;
        }
        
        .sidebar a {
            color: #ecf0f1;
            padding: 12px 20px;
            display: block;
            text-decoration: none;
            border-left: 3px solid transparent;
            transition: all 0.3s;
        }
        
        .sidebar a:hover,
        .sidebar a.active {
            background-color: #34495e;
            border-left-color: #667eea;
            color: white;
        }
        
        .main-content {
            margin-left: 250px;
            padding: 30px;
            min-height: calc(100vh - 56px);
        }
        
        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            border-left: 4px solid #667eea;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.12);
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: 700;
            color: #667eea;
            margin: 10px 0;
        }
        
        .stat-label {
            color: #666;
            font-size: 14px;
            font-weight: 500;
        }
        
        .stat-icon {
            font-size: 32px;
            color: #667eea;
            opacity: 0.2;
            text-align: right;
            margin-bottom: 10px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
        }
        
        .btn-primary:hover {
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }
        
        .page-title {
            font-weight: 600;
            color: #333;
            margin-bottom: 30px;
            font-size: 28px;
        }
        
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                position: relative;
                top: 0;
                min-height: auto;
                padding: 10px 0;
            }
            
            .main-content {
                margin-left: 0;
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">
                <i class="bi bi-graph-up"></i> Business Management System
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle"></i> ${username}
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="#">Profile</a></li>
                            <li><a class="dropdown-item" href="#">Settings</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Logout</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <!-- Sidebar -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/dashboard" class="active">
            <i class="bi bi-house-door"></i> Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/employees">
            <i class="bi bi-people"></i> Employees
        </a>
        <a href="${pageContext.request.contextPath}/products">
            <i class="bi bi-box"></i> Products
        </a>
        <a href="${pageContext.request.contextPath}/customers">
            <i class="bi bi-person-check"></i> Customers
        </a>
        <a href="${pageContext.request.contextPath}/orders">
            <i class="bi bi-bag-check"></i> Orders
        </a>
        <a href="${pageContext.request.contextPath}/reports">
            <i class="bi bi-file-earmark-text"></i> Reports
        </a>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <h1 class="page-title">Dashboard</h1>
        <p style="color: #666; margin-bottom: 30px;">Welcome to Business Management System - Your business control center</p>
        
        <div class="row">
            <!-- Employees Stats -->
            <div class="col-md-6 col-lg-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="bi bi-people"></i>
                    </div>
                    <div class="stat-label">Total Employees</div>
                    <div class="stat-number">${totalEmployees}</div>
                    <small class="text-success">
                        <i class="bi bi-arrow-up"></i> ${activeEmployees} Active
                    </small>
                </div>
            </div>
            
            <!-- Products Stats -->
            <div class="col-md-6 col-lg-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="bi bi-box"></i>
                    </div>
                    <div class="stat-label">Total Products</div>
                    <div class="stat-number">${totalProducts}</div>
                    <small class="text-warning">
                        <i class="bi bi-exclamation-triangle"></i> ${lowStockProducts} Low Stock
                    </small>
                </div>
            </div>
            
            <!-- Customers Stats -->
            <div class="col-md-6 col-lg-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="bi bi-person-check"></i>
                    </div>
                    <div class="stat-label">Total Customers</div>
                    <div class="stat-number">${totalCustomers}</div>
                    <small class="text-success">
                        <i class="bi bi-arrow-up"></i> ${activeCustomers} Active
                    </small>
                </div>
            </div>
            
            <!-- Orders Stats -->
            <div class="col-md-6 col-lg-3">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="bi bi-bag-check"></i>
                    </div>
                    <div class="stat-label">Total Orders</div>
                    <div class="stat-number">${totalOrders}</div>
                    <small class="text-danger">
                        <i class="bi bi-clock"></i> ${pendingOrders} Pending
                    </small>
                </div>
            </div>
        </div>
        
        <div class="row" style="margin-top: 30px;">
            <div class="col-lg-6">
                <div class="stat-card" style="border-left-color: #27ae60;">
                    <div class="stat-label" style="color: #27ae60; font-size: 16px; font-weight: 600;">Total Revenue</div>
                    <div class="stat-number" style="color: #27ae60; font-size: 36px;">$<c:out value="${totalRevenue}" /></div>
                    <small>From completed orders</small>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="card" style="border-radius: 10px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);">
                    <div class="card-body">
                        <h5 class="card-title" style="color: #333; font-weight: 600;">Quick Actions</h5>
                        <a href="${pageContext.request.contextPath}/employees/add" class="btn btn-sm btn-primary me-2">
                            <i class="bi bi-plus-circle"></i> Add Employee
                        </a>
                        <a href="${pageContext.request.contextPath}/products/add" class="btn btn-sm btn-primary me-2">
                            <i class="bi bi-plus-circle"></i> Add Product
                        </a>
                        <a href="${pageContext.request.contextPath}/orders/add" class="btn btn-sm btn-primary">
                            <i class="bi bi-plus-circle"></i> New Order
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
