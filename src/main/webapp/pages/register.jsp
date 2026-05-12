<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Business Management - Register</title>
        <jsp:include page="/WEB-INF/includes/scripts.jsp" />
    </head>

    <body class="auth-background">
        <div class="register-container">
            <div class="register-header">
                <h1>Create Account</h1>
                <p>Join our Business Management System</p>
            </div>
            }
            .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            }
            .alert {
            margin-bottom: 20px;
            border-radius: 5px;
            }
            </style>
            </head>

            <body>
                <div class="register-container">
                    <div class="register-header">
                        <h1>Create Account</h1>
                        <p>Join Business Management System</p>
                    </div>

                    <% if (request.getAttribute("error") !=null) { %>
                        <div class="alert alert-danger" role="alert">
                            <%= request.getAttribute("error") %>
                        </div>
                        <% } %>

                            <% if (request.getAttribute("success") !=null) { %>
                                <div class="alert alert-success" role="alert">
                                    <%= request.getAttribute("success") %>
                                </div>
                                <% } %>

                                    <form action="${pageContext.request.contextPath}/register" method="POST"
                                        id="registerForm" data-validate="true">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="mb-3">
                                                    <label for="firstName" class="form-label">First Name</label>
                                                    <input type="text" class="form-control" id="firstName"
                                                        name="firstName" required>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="mb-3">
                                                    <label for="lastName" class="form-label">Last Name</label>
                                                    <input type="text" class="form-control" id="lastName"
                                                        name="lastName" required>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="mb-3">
                                            <label for="username" class="form-label">Username</label>
                                            <input type="text" class="form-control" id="username" name="username"
                                                required>
                                        </div>

                                        <div class="mb-3">
                                            <label for="email" class="form-label">Email</label>
                                            <input type="email" class="form-control" id="email" name="email" required>
                                        </div>

                                        <div class="mb-3">
                                            <label for="password" class="form-label">Password</label>
                                            <input type="password" class="form-control" id="password" name="password"
                                                required>
                                        </div>

                                        <div class="mb-3">
                                            <label for="department" class="form-label">Department</label>
                                            <input type="text" class="form-control" id="department" name="department">
                                        </div>

                                        <button type="submit" class="btn btn-register">Register</button>
                                    </form>

                                    <div class="login-link">
                                        <p>Already have an account? <a
                                                href="${pageContext.request.contextPath}/login">Login here</a></p>
                                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

    </html>