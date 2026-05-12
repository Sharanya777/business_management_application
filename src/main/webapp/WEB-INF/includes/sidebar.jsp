<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!-- Sidebar Navigation -->
        <div class="sidebar">
            <a href="${pageContext.request.contextPath}/dashboard" class="<c:if test='${param.active == "
                dashboard"}'>active</c:if>">
                <span class="sidebar-icon"><i class="bi bi-speedometer2"></i></span>
                Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/employees" class="<c:if test='${param.active == "
                employees"}'>active</c:if>">
                <span class="sidebar-icon"><i class="bi bi-people"></i></span>
                Employees
            </a>
            <a href="${pageContext.request.contextPath}/products" class="<c:if test='${param.active == "
                products"}'>active</c:if>">
                <span class="sidebar-icon"><i class="bi bi-box"></i></span>
                Products
            </a>
            <a href="${pageContext.request.contextPath}/customers" class="<c:if test='${param.active == "
                customers"}'>active</c:if>">
                <span class="sidebar-icon"><i class="bi bi-person-vcard"></i></span>
                Customers
            </a>
            <a href="${pageContext.request.contextPath}/orders" class="<c:if test='${param.active == " orders"}'>active
                </c:if>">
                <span class="sidebar-icon"><i class="bi bi-receipt"></i></span>
                Orders
            </a>
        </div>