<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Details - Business Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .navbar-brand { font-weight: 600; color: white !important; }
        .sidebar { min-height: calc(100vh - 56px); background-color: #2c3e50; padding: 20px 0; position: fixed; left: 0; top: 56px; width: 250px; overflow-y: auto; }
        .sidebar a { color: #ecf0f1; padding: 12px 20px; display: block; text-decoration: none; border-left: 3px solid transparent; }
        .sidebar a.active { background-color: #34495e; border-left-color: #667eea; color: white; }
        .main-content { margin-left: 250px; padding: 30px; min-height: calc(100vh - 56px); }
        .detail-card { background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); padding: 30px; margin-bottom: 30px; }
        .detail-row { border-bottom: 1px solid #eee; padding: 15px 0; }
        .detail-row:last-child { border-bottom: none; }
        .detail-label { font-weight: 600; color: #667eea; width: 30%; }
        .detail-value { color: #333; }
        .page-title { font-weight: 600; color: #333; margin-bottom: 30px; font-size: 28px; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">Business Management System</a>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </nav>
    
    <!-- Sidebar -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/dashboard"><i class="bi bi-house-door"></i> Dashboard</a>
        <a href="${pageContext.request.contextPath}/employees" class="active"><i class="bi bi-people"></i> Employees</a>
        <a href="${pageContext.request.contextPath}/products"><i class="bi bi-box"></i> Products</a>
        <a href="${pageContext.request.contextPath}/customers"><i class="bi bi-person-check"></i> Customers</a>
        <a href="${pageContext.request.contextPath}/orders"><i class="bi bi-bag-check"></i> Orders</a>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <h1 class="page-title">Employee Details</h1>
        
        <div class="detail-card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
                <h3 style="color: #333; font-weight: 600; margin: 0;">
                    ${employee.firstName} ${employee.lastName}
                </h3>
                <div>
                    <a href="${pageContext.request.contextPath}/employees/edit/${employee.id}" class="btn btn-warning btn-sm">
                        <i class="bi bi-pencil"></i> Edit
                    </a>
                    <a href="${pageContext.request.contextPath}/employees" class="btn btn-secondary btn-sm">
                        <i class="bi bi-arrow-left"></i> Back
                    </a>
                </div>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Employee ID</span>
                <span class="detail-value">${employee.empId}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Email</span>
                <span class="detail-value">${employee.email}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Phone</span>
                <span class="detail-value">${employee.phone}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Department</span>
                <span class="detail-value">${employee.department}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Position</span>
                <span class="detail-value">${employee.position}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Salary</span>
                <span class="detail-value">$${employee.salary}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Employment Type</span>
                <span class="detail-value">${employee.employmentType}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Hire Date</span>
                <span class="detail-value">${employee.hireDate}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Status</span>
                <span class="detail-value">
                    <span class="badge 
                        <c:choose>
                            <c:when test="${employee.status == 'ACTIVE'}">bg-success</c:when>
                            <c:when test="${employee.status == 'INACTIVE'}">bg-danger</c:when>
                            <c:otherwise>bg-warning</c:otherwise>
                        </c:choose>">
                        ${employee.status}
                    </span>
                </span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Address</span>
                <span class="detail-value">${employee.address}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Date of Birth</span>
                <span class="detail-value">${employee.dateOfBirth}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Notes</span>
                <span class="detail-value">${employee.notes}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Created</span>
                <span class="detail-value">${employee.createdAt}</span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">Last Updated</span>
                <span class="detail-value">${employee.updatedAt}</span>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
