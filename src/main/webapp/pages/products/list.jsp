<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - Business Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .navbar-brand { font-weight: 600; color: white !important; }
        .sidebar { min-height: calc(100vh - 56px); background-color: #2c3e50; padding: 20px 0; position: fixed; left: 0; top: 56px; width: 250px; overflow-y: auto; }
        .sidebar a { color: #ecf0f1; padding: 12px 20px; display: block; text-decoration: none; border-left: 3px solid transparent; transition: all 0.3s; }
        .sidebar a:hover, .sidebar a.active { background-color: #34495e; border-left-color: #667eea; color: white; }
        .main-content { margin-left: 250px; padding: 30px; min-height: calc(100vh - 56px); }
        .page-title { font-weight: 600; color: #333; margin-bottom: 30px; font-size: 28px; }
        .table-container { background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); padding: 20px; margin-bottom: 30px; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; }
        .btn-primary:hover { background: linear-gradient(135deg, #764ba2 0%, #667eea 100%); }
        .table { margin-bottom: 0; }
        .table thead th { border-top: none; font-weight: 600; color: #333; background-color: #f8f9fa; }
        .table tbody td { vertical-align: middle; }
        .btn-action { padding: 5px 10px; font-size: 12px; margin: 0 2px; }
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
        <a href="${pageContext.request.contextPath}/employees"><i class="bi bi-people"></i> Employees</a>
        <a href="${pageContext.request.contextPath}/products" class="active"><i class="bi bi-box"></i> Products</a>
        <a href="${pageContext.request.contextPath}/customers"><i class="bi bi-person-check"></i> Customers</a>
        <a href="${pageContext.request.contextPath}/orders"><i class="bi bi-bag-check"></i> Orders</a>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
            <h1 class="page-title" style="margin-bottom: 0;">Products Management</h1>
            <a href="${pageContext.request.contextPath}/products/add" class="btn btn-primary">
                <i class="bi bi-plus-circle"></i> Add Product
            </a>
        </div>
        
        <div class="table-container">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>Product Code</th>
                        <th>Name</th>
                        <th>Category</th>
                        <th>Cost Price</th>
                        <th>Selling Price</th>
                        <th>Quantity</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>${product.productCode}</td>
                            <td>${product.name}</td>
                            <td>${product.category}</td>
                            <td>$${product.costPrice}</td>
                            <td>$${product.sellingPrice}</td>
                            <td>
                                <span class="badge <c:if test="${product.quantity <= product.reorderLevel}">bg-danger</c:if><c:if test="${product.quantity > product.reorderLevel}">bg-success</c:if>">
                                    ${product.quantity}
                                </span>
                            </td>
                            <td>
                                <span class="badge 
                                    <c:choose>
                                        <c:when test="${product.status == 'ACTIVE'}">bg-success</c:when>
                                        <c:otherwise>bg-danger</c:otherwise>
                                    </c:choose>">
                                    ${product.status}
                                </span>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/products/edit/${product.id}" class="btn btn-warning btn-sm btn-action">
                                    <i class="bi bi-pencil"></i> Edit
                                </a>
                                <a href="${pageContext.request.contextPath}/products/delete/${product.id}" class="btn btn-danger btn-sm btn-action" onclick="return confirm('Are you sure?')">
                                    <i class="bi bi-trash"></i> Delete
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <c:if test="${empty products}">
                <p class="text-center text-muted" style="padding: 20px;">No products found. <a href="${pageContext.request.contextPath}/products/add">Add one</a></p>
            </c:if>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
