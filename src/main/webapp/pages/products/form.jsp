<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Form - Business Management System</title>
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
        .form-container { background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); padding: 30px; max-width: 600px; }
        .page-title { font-weight: 600; color: #333; margin-bottom: 30px; font-size: 28px; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border: none; }
        .form-label { font-weight: 500; color: #333; }
        .form-control:focus { border-color: #667eea; box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25); }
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
        <h1 class="page-title">
            <c:choose>
                <c:when test="${product.id == null}">Add New Product</c:when>
                <c:otherwise>Edit Product</c:otherwise>
            </c:choose>
        </h1>
        
        <div class="form-container">
            <c:if test="${error != null}">
                <div class="alert alert-danger" role="alert">
                    ${error}
                </div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/products/${product.id == null ? 'save' : 'update'}" method="POST">
                <input type="hidden" name="id" value="${product.id}">
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="productCode" class="form-label">Product Code</label>
                        <input type="text" class="form-control" id="productCode" name="productCode" value="${product.productCode}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="name" class="form-label">Product Name</label>
                        <input type="text" class="form-control" id="name" name="name" value="${product.name}" required>
                    </div>
                </div>
                
                <div class="mb-3">
                    <label for="description" class="form-label">Description</label>
                    <textarea class="form-control" id="description" name="description" rows="2">${product.description}</textarea>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="category" class="form-label">Category</label>
                        <input type="text" class="form-control" id="category" name="category" value="${product.category}">
                    </div>
                    <div class="col-md-6">
                        <label for="supplier" class="form-label">Supplier</label>
                        <input type="text" class="form-control" id="supplier" name="supplier" value="${product.supplier}">
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="costPrice" class="form-label">Cost Price</label>
                        <input type="number" class="form-control" id="costPrice" name="costPrice" value="${product.costPrice}" step="0.01" required>
                    </div>
                    <div class="col-md-6">
                        <label for="sellingPrice" class="form-label">Selling Price</label>
                        <input type="number" class="form-control" id="sellingPrice" name="sellingPrice" value="${product.sellingPrice}" step="0.01" required>
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="quantity" class="form-label">Quantity</label>
                        <input type="number" class="form-control" id="quantity" name="quantity" value="${product.quantity}">
                    </div>
                    <div class="col-md-6">
                        <label for="reorderLevel" class="form-label">Reorder Level</label>
                        <input type="number" class="form-control" id="reorderLevel" name="reorderLevel" value="${product.reorderLevel}">
                    </div>
                </div>
                
                <div class="mb-3">
                    <label for="status" class="form-label">Status</label>
                    <select class="form-control" id="status" name="status">
                        <option value="ACTIVE" <c:if test="${product.status == 'ACTIVE'}">selected</c:if>>Active</option>
                        <option value="INACTIVE" <c:if test="${product.status == 'INACTIVE'}">selected</c:if>>Inactive</option>
                        <option value="DISCONTINUED" <c:if test="${product.status == 'DISCONTINUED'}">selected</c:if>>Discontinued</option>
                    </select>
                </div>
                
                <div style="display: flex; gap: 10px;">
                    <button type="submit" class="btn btn-primary">
                        <c:choose>
                            <c:when test="${product.id == null}">Add Product</c:when>
                            <c:otherwise>Update Product</c:otherwise>
                        </c:choose>
                    </button>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
