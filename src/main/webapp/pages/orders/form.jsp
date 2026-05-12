<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Form - Business Management System</title>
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
        .form-container { background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); padding: 30px; max-width: 700px; }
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
        <a href="${pageContext.request.contextPath}/products"><i class="bi bi-box"></i> Products</a>
        <a href="${pageContext.request.contextPath}/customers"><i class="bi bi-person-check"></i> Customers</a>
        <a href="${pageContext.request.contextPath}/orders" class="active"><i class="bi bi-bag-check"></i> Orders</a>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <h1 class="page-title">
            <c:choose>
                <c:when test="${order.id == null}">Create New Order</c:when>
                <c:otherwise>Edit Order</c:otherwise>
            </c:choose>
        </h1>
        
        <div class="form-container">
            <c:if test="${error != null}">
                <div class="alert alert-danger" role="alert">
                    ${error}
                </div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/orders/${order.id == null ? 'save' : 'update'}" method="POST">
                <input type="hidden" name="id" value="${order.id}">
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="orderNumber" class="form-label">Order Number</label>
                        <input type="text" class="form-control" id="orderNumber" name="orderNumber" value="${order.orderNumber}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="customerId" class="form-label">Customer ID</label>
                        <input type="number" class="form-control" id="customerId" name="customerId" value="${order.customerId}" required>
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="orderDate" class="form-label">Order Date</label>
                        <input type="date" class="form-control" id="orderDate" name="orderDate" value="${order.orderDate}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="deliveryDate" class="form-label">Delivery Date</label>
                        <input type="date" class="form-control" id="deliveryDate" name="deliveryDate" value="${order.deliveryDate}">
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="totalAmount" class="form-label">Total Amount</label>
                        <input type="number" class="form-control" id="totalAmount" name="totalAmount" value="${order.totalAmount}" step="0.01" required>
                    </div>
                    <div class="col-md-6">
                        <label for="discount" class="form-label">Discount</label>
                        <input type="number" class="form-control" id="discount" name="discount" value="${order.discount}" step="0.01">
                    </div>
                </div>
                
                <div class="mb-3">
                    <label for="netAmount" class="form-label">Net Amount</label>
                    <input type="number" class="form-control" id="netAmount" name="netAmount" value="${order.netAmount}" step="0.01">
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="status" class="form-label">Order Status</label>
                        <select class="form-control" id="status" name="status">
                            <option value="PENDING" <c:if test="${order.status == 'PENDING'}">selected</c:if>>Pending</option>
                            <option value="CONFIRMED" <c:if test="${order.status == 'CONFIRMED'}">selected</c:if>>Confirmed</option>
                            <option value="SHIPPED" <c:if test="${order.status == 'SHIPPED'}">selected</c:if>>Shipped</option>
                            <option value="DELIVERED" <c:if test="${order.status == 'DELIVERED'}">selected</c:if>>Delivered</option>
                            <option value="CANCELLED" <c:if test="${order.status == 'CANCELLED'}">selected</c:if>>Cancelled</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="paymentStatus" class="form-label">Payment Status</label>
                        <select class="form-control" id="paymentStatus" name="paymentStatus">
                            <option value="PENDING" <c:if test="${order.paymentStatus == 'PENDING'}">selected</c:if>>Pending</option>
                            <option value="PAID" <c:if test="${order.paymentStatus == 'PAID'}">selected</c:if>>Paid</option>
                            <option value="PARTIAL" <c:if test="${order.paymentStatus == 'PARTIAL'}">selected</c:if>>Partial</option>
                        </select>
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="paymentMethod" class="form-label">Payment Method</label>
                        <select class="form-control" id="paymentMethod" name="paymentMethod">
                            <option value="CASH">Cash</option>
                            <option value="CARD">Card</option>
                            <option value="CHEQUE">Cheque</option>
                            <option value="ONLINE">Online</option>
                        </select>
                    </div>
                </div>
                
                <div class="mb-3">
                    <label for="shippingAddress" class="form-label">Shipping Address</label>
                    <textarea class="form-control" id="shippingAddress" name="shippingAddress" rows="2">${order.shippingAddress}</textarea>
                </div>
                
                <div class="mb-3">
                    <label for="notes" class="form-label">Notes</label>
                    <textarea class="form-control" id="notes" name="notes" rows="2">${order.notes}</textarea>
                </div>
                
                <div style="display: flex; gap: 10px;">
                    <button type="submit" class="btn btn-primary">
                        <c:choose>
                            <c:when test="${order.id == null}">Create Order</c:when>
                            <c:otherwise>Update Order</c:otherwise>
                        </c:choose>
                    </button>
                    <a href="${pageContext.request.contextPath}/orders" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
