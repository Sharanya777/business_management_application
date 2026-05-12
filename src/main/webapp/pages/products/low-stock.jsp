<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Low Stock Products - Business Management System</title>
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
        .alert-box { background-color: #fff3cd; border: 1px solid #ffc107; border-radius: 10px; padding: 20px; margin-bottom: 30px; }
        .table-container { background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); padding: 20px; margin-bottom: 30px; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; }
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
        <h1 class="page-title">Low Stock Products</h1>
        
        <div class="alert-box">
            <i class="bi bi-exclamation-triangle"></i>
            <strong>Warning!</strong> The following products have quantity at or below their reorder level and should be restocked soon.
        </div>
        
        <div class="table-container">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>Product Code</th>
                        <th>Name</th>
                        <th>Category</th>
                        <th>Current Qty</th>
                        <th>Reorder Level</th>
                        <th>Shortage</th>
                        <th>Supplier</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>${product.productCode}</td>
                            <td>${product.name}</td>
                            <td>${product.category}</td>
                            <td>
                                <span class="badge bg-danger">
                                    ${product.quantity}
                                </span>
                            </td>
                            <td>${product.reorderLevel}</td>
                            <td>
                                <strong style="color: #dc3545;">
                                    ${product.reorderLevel - product.quantity}
                                </strong>
                            </td>
                            <td>${product.supplier}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/products/edit/${product.id}" class="btn btn-warning btn-sm btn-action">
                                    <i class="bi bi-pencil"></i> Edit
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <c:if test="${empty products}">
                <p class="text-center text-success" style="padding: 20px;">
                    <i class="bi bi-check-circle"></i> All products are well stocked!
                </p>
            </c:if>
        </div>
        
        <a href="${pageContext.request.contextPath}/products" class="btn btn-secondary">
            <i class="bi bi-arrow-left"></i> Back to Products
        </a>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
