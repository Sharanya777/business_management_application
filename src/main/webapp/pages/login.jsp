<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Business Management - Login</title>
        <jsp:include page="/WEB-INF/includes/scripts.jsp" />
    </head>

    <body class="auth-background">
        <div class="login-container">
            <div class="login-header">
                <h1>Business Management</h1>
                <p>Professional Business Management System</p>
            </div>

            <% if (request.getAttribute("error") !=null) { %>
                <div class="alert alert-danger" role="alert">
                    <%= request.getAttribute("error") %>
                </div>
                <% } %>

                    <form action="${pageContext.request.contextPath}/login" method="POST" id="loginForm"
                        data-validate="true">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                        <div class="mb-3">
                            <label for="username" class="form-label">Username</label>
                            <input type="text" class="form-control" id="username" name="username" required
                                minlength="3">
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" class="form-control" id="password" name="password" required
                                minlength="6">
                        </div>

                        <button type="submit" class="btn btn-login">Login</button>
                    </form>

                    <div class="register-link">
                        <p>Don't have an account? <a href="${pageContext.request.contextPath}/register">Register
                                here</a></p>
                    </div>
        </div>
    </body>

    </html>