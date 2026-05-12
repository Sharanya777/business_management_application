<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Form - Business Management System</title>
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
        <a href="${pageContext.request.contextPath}/employees" class="active"><i class="bi bi-people"></i> Employees</a>
        <a href="${pageContext.request.contextPath}/products"><i class="bi bi-box"></i> Products</a>
        <a href="${pageContext.request.contextPath}/customers"><i class="bi bi-person-check"></i> Customers</a>
        <a href="${pageContext.request.contextPath}/orders"><i class="bi bi-bag-check"></i> Orders</a>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <h1 class="page-title">
            <c:choose>
                <c:when test="${employee.id == null}">Add New Employee</c:when>
                <c:otherwise>Edit Employee</c:otherwise>
            </c:choose>
        </h1>
        
        <div class="form-container">
            <c:if test="${error != null}">
                <div class="alert alert-danger" role="alert">
                    ${error}
                </div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/employees/${employee.id == null ? 'save' : 'update'}" method="POST">
                <input type="hidden" name="id" value="${employee.id}">
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="empId" class="form-label">Employee ID</label>
                        <input type="text" class="form-control" id="empId" name="empId" value="${employee.empId}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="firstName" class="form-label">First Name</label>
                        <input type="text" class="form-control" id="firstName" name="firstName" value="${employee.firstName}" required>
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="lastName" class="form-label">Last Name</label>
                        <input type="text" class="form-control" id="lastName" name="lastName" value="${employee.lastName}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" name="email" value="${employee.email}" required>
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="phone" class="form-label">Phone</label>
                        <input type="text" class="form-control" id="phone" name="phone" value="${employee.phone}">
                    </div>
                    <div class="col-md-6">
                        <label for="department" class="form-label">Department</label>
                        <input type="text" class="form-control" id="department" name="department" value="${employee.department}">
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="position" class="form-label">Position</label>
                        <input type="text" class="form-control" id="position" name="position" value="${employee.position}">
                    </div>
                    <div class="col-md-6">
                        <label for="salary" class="form-label">Salary</label>
                        <input type="number" class="form-control" id="salary" name="salary" value="${employee.salary}" step="0.01">
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="hireDate" class="form-label">Hire Date</label>
                        <input type="date" class="form-control" id="hireDate" name="hireDate" value="${employee.hireDate}">
                    </div>
                    <div class="col-md-6">
                        <label for="status" class="form-label">Status</label>
                        <select class="form-control" id="status" name="status">
                            <option value="ACTIVE" <c:if test="${employee.status == 'ACTIVE'}">selected</c:if>>Active</option>
                            <option value="INACTIVE" <c:if test="${employee.status == 'INACTIVE'}">selected</c:if>>Inactive</option>
                            <option value="ON_LEAVE" <c:if test="${employee.status == 'ON_LEAVE'}">selected</c:if>>On Leave</option>
                        </select>
                    </div>
                </div>
                
                <div class="mb-3">
                    <label for="address" class="form-label">Address</label>
                    <input type="text" class="form-control" id="address" name="address" value="${employee.address}">
                </div>
                
                <div class="mb-3">
                    <label for="notes" class="form-label">Notes</label>
                    <textarea class="form-control" id="notes" name="notes" rows="3">${employee.notes}</textarea>
                </div>
                
                <div style="display: flex; gap: 10px;">
                    <button type="submit" class="btn btn-primary">
                        <c:choose>
                            <c:when test="${employee.id == null}">Add Employee</c:when>
                            <c:otherwise>Update Employee</c:otherwise>
                        </c:choose>
                    </button>
                    <a href="${pageContext.request.contextPath}/employees" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
