<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>500 - Server Error</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <style>
            .error-page {
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            }

            .error-container {
                text-align: center;
                background: white;
                padding: 50px;
                border-radius: 15px;
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
                max-width: 500px;
            }

            .error-code {
                font-size: 120px;
                font-weight: 700;
                color: #dc3545;
                margin: 0;
                line-height: 1;
            }

            .error-title {
                font-size: 32px;
                font-weight: 600;
                color: #333;
                margin: 20px 0 10px 0;
            }

            .error-message {
                color: #666;
                margin-bottom: 30px;
                font-size: 16px;
            }

            .error-details {
                background: #f8f9fa;
                padding: 15px;
                border-radius: 5px;
                margin-bottom: 30px;
                text-align: left;
                font-size: 13px;
                color: #555;
                max-height: 150px;
                overflow-y: auto;
            }

            .error-actions {
                display: flex;
                gap: 10px;
                justify-content: center;
            }

            .error-actions a {
                padding: 10px 25px;
                border-radius: 5px;
                text-decoration: none;
                font-weight: 600;
                transition: all 0.3s;
            }

            .btn-home {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
            }

            .btn-home:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
                color: white;
            }

            .btn-back {
                background: #e9ecef;
                color: #333;
            }

            .btn-back:hover {
                background: #dee2e6;
                color: #333;
            }

            .error-icon {
                font-size: 60px;
                color: #dc3545;
                margin-bottom: 20px;
            }
        </style>
    </head>

    <body>
        <div class="error-page">
            <div class="error-container">
                <div class="error-icon">
                    <i class="bi bi-exclamation-circle"></i>
                </div>
                <p class="error-code">500</p>
                <h1 class="error-title">Server Error</h1>
                <p class="error-message">
                    Oops! Something went wrong on our end. Our team has been notified and will fix it shortly.
                </p>
                <c:if test="${not empty exception or not empty error}">
                    <div class="error-details">
                        <strong>Error Details:</strong><br />
                        <c:choose>
                            <c:when test="${not empty exception}">${exception}</c:when>
                            <c:otherwise>${error}</c:otherwise>
                        </c:choose>
                    </div>
                </c:if>
                        <div class="error-actions">
                            <a href="${pageContext.request.contextPath}/dashboard" class="error-actions a btn-home">
                                <i class="bi bi-house"></i> Go to Dashboard
                            </a>
                            <a href="javascript:location.reload()" class="error-actions a btn-back">
                                <i class="bi bi-arrow-clockwise"></i> Try Again
                            </a>
                        </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>