# Business Management Web Application

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![License](https://img.shields.io/badge/license-MIT-blue)
![Version](https://img.shields.io/badge/version-1.0.0-blue)

A production-grade, full-stack business management system built with Java Spring Boot, MySQL, and Bootstrap. This comprehensive application provides an integrated solution for managing employees, products, customers, and orders with a responsive web interface.

## 📋 Table of Contents

- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Database Configuration](#database-configuration)
- [Running the Application](#running-the-application)
- [Deployment Guide](#deployment-guide)
- [API Endpoints](#api-endpoints)
- [Testing](#testing)
- [Troubleshooting](#troubleshooting)
- [Future Enhancements](#future-enhancements)

## ✨ Features

### Core Features
- ✅ **User Authentication & Authorization** - Secure login/registration with role-based access control
- ✅ **Employee Management** - Complete CRUD operations for employee records
- ✅ **Product Management** - Inventory management with low-stock alerts
- ✅ **Customer Management** - Customer database with classification
- ✅ **Order Management** - Order creation, tracking, and status management
- ✅ **Dashboard Analytics** - Real-time business insights and KPIs
- ✅ **Responsive UI** - Mobile-friendly Bootstrap 5 interface
- ✅ **Data Validation** - Comprehensive input validation and error handling

### Advanced Features
- Session Management & Security
- Data Export Capabilities
- Audit Logging
- Scalable Database Design
- RESTful API Architecture
- JUnit Unit Tests
- Transaction Management

## 🛠 Technology Stack

### Backend
- **Framework**: Spring Boot 3.1.5
- **Language**: Java 17
- **Build Tool**: Maven 3.9+
- **ORM**: Spring Data JPA / Hibernate
- **Security**: Spring Security with BCrypt

### Frontend
- **Template Engine**: JSP
- **Framework**: Bootstrap 5.3
- **Icons**: Bootstrap Icons
- **Client-side**: Vanilla JavaScript

### Database
- **DBMS**: MySQL 8.0+
- **JDBC Driver**: MySQL Connector/J 8.0.33

### Testing
- **Unit Testing**: JUnit 5
- **Mocking**: Mockito
- **Test Scope**: Service & Repository layers

### Server
- **Application Server**: Apache Tomcat 10.x (Embedded)
- **Port**: 8080
- **Context Path**: /business-app

## 📁 Project Structure

```
business-management-app/
├── src/
│   ├── main/
│   │   ├── java/com/businessmgmt/
│   │   │   ├── config/           # Spring configuration classes
│   │   │   ├── controller/       # REST & MVC controllers
│   │   │   ├── service/          # Business logic services
│   │   │   ├── dao/              # Repository interfaces
│   │   │   ├── model/            # Entity classes
│   │   │   ├── filter/           # Custom filters
│   │   │   ├── util/             # Utility classes
│   │   │   └── BusinessManagementApplication.java
│   │   ├── resources/
│   │   │   └── application.properties  # Configuration
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       ├── pages/            # JSP pages
│   │       │   ├── login.jsp
│   │       │   ├── register.jsp
│   │       │   ├── dashboard.jsp
│   │       │   ├── employees/
│   │       │   ├── products/
│   │       │   ├── customers/
│   │       │   └── orders/
│   │       └── assets/           # CSS, JS, images
│   └── test/
│       └── java/com/businessmgmt/  # Unit tests
├── database/
│   └── schema.sql                # Database initialization
├── pom.xml                       # Maven configuration
└── README.md                     # This file
```

## 📋 Prerequisites

Before running this application, ensure you have the following installed:

- **Java Development Kit (JDK)** 17 or higher
  ```bash
  java -version
  ```

- **Maven** 3.9 or higher
  ```bash
  mvn --version
  ```

- **MySQL Server** 8.0 or higher
  ```bash
  mysql --version
  ```

- **Git** (optional, for version control)

## 🚀 Installation & Setup

### Step 1: Clone or Download the Project

```bash
cd D:\Internship_Project\business-management-app
```

### Step 2: Update MySQL Credentials

Edit `src/main/resources/application.properties`:

```properties
# Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/business_management_db?useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=root  # Change this to your MySQL password
```

### Step 3: Build the Project

```bash
mvn clean install
```

This command will:
- Download all dependencies
- Compile Java source code
- Run unit tests
- Package the application

## 🗄 Database Configuration

### Create Database

Open MySQL and execute the database schema:

```bash
mysql -u root -p < database/schema.sql
```

Or manually in MySQL client:

```sql
SOURCE D:\Internship_Project\business-management-app\database\schema.sql;
```

### Default Credentials

After running the schema, you can login with:
- **Username**: `admin`
- **Password**: `admin123`

### Sample Data

The schema includes sample data for:
- 1 Admin User
- 3 Sample Employees
- 3 Sample Customers
- 3 Sample Products
- 3 Sample Orders

## ▶️ Running the Application

### Option 1: Run with Maven

```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080/business-app`

### Option 2: Run Compiled JAR

First, build the project:
```bash
mvn clean package
```

Then run:
```bash
java -jar target/business-management-app-1.0.0-PRODUCTION.war
```

### Option 3: Deploy to Tomcat

1. Build the project:
   ```bash
   mvn clean package
   ```

2. Copy the WAR file to Tomcat:
   ```bash
   copy target\business-management-app.war C:\apache-tomcat\webapps\
   ```

3. Start Tomcat:
   ```bash
   C:\apache-tomcat\bin\startup.bat
   ```

## 📦 Deployment Guide

### Production Deployment Steps

#### 1. Environment Setup
- Install Java 17 JDK on production server
- Install MySQL 8.0 on production server
- Set environment variables for Java

#### 2. Database Setup
```bash
# Connect to MySQL
mysql -u root -p

# Execute schema
SOURCE /path/to/schema.sql;
```

#### 3. Application Configuration
Update `application.properties` for production:
```properties
spring.datasource.url=jdbc:mysql://prod-db-host:3306/business_management_db
spring.datasource.username=prod_user
spring.datasource.password=secure_password

# Disable debug logging in production
logging.level.root=WARN
logging.level.com.businessmgmt=INFO

# Enable HTTPS
server.ssl.enabled=true
server.ssl.key-store=classpath:keystore.p12
server.ssl.key-store-password=keystorepass
```

#### 4. Build & Deploy
```bash
# Build
mvn clean package -DskipTests

# Deploy to Tomcat
cp target/business-management-app.war /var/lib/tomcat/webapps/
```

#### 5. Health Check
Visit: `http://your-server:8080/business-app/login`

### Docker Deployment

Create `Dockerfile`:
```dockerfile
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY target/business-management-app.war .
EXPOSE 8080
CMD ["java", "-jar", "business-management-app.war"]
```

Build and run:
```bash
docker build -t business-management-app .
docker run -p 8080:8080 --name bma business-management-app
```

### Cloud Deployment (AWS/Azure)

1. **AWS EC2**:
   - Launch EC2 instance with Java 17
   - Install MySQL on RDS
   - Deploy WAR to Tomcat

2. **Azure App Service**:
   - Create Java app service
   - Configure MySQL database
   - Deploy using GitHub Actions

## 🔌 API Endpoints

### Authentication
- `POST /login` - User login
- `POST /register` - User registration
- `GET /logout` - User logout

### Dashboard
- `GET /dashboard` - Main dashboard with analytics

### Employees
- `GET /employees` - List all employees
- `GET /employees/add` - Show add employee form
- `POST /employees/save` - Create new employee
- `GET /employees/edit/{id}` - Show edit form
- `POST /employees/update` - Update employee
- `GET /employees/delete/{id}` - Delete employee
- `GET /employees/{id}` - View employee details

### Products
- `GET /products` - List all products
- `GET /products/add` - Show add product form
- `POST /products/save` - Create new product
- `GET /products/edit/{id}` - Show edit form
- `POST /products/update` - Update product
- `GET /products/delete/{id}` - Delete product
- `GET /products/low-stock` - View low stock products

### Customers
- `GET /customers` - List all customers
- `GET /customers/add` - Show add customer form
- `POST /customers/save` - Create new customer
- `GET /customers/edit/{id}` - Show edit form
- `POST /customers/update` - Update customer
- `GET /customers/delete/{id}` - Delete customer

### Orders
- `GET /orders` - List all orders
- `GET /orders/add` - Show add order form
- `POST /orders/save` - Create new order
- `GET /orders/edit/{id}` - Show edit form
- `POST /orders/update` - Update order
- `GET /orders/delete/{id}` - Delete order
- `GET /orders/pending` - View pending orders

## 🧪 Testing

### Run Unit Tests

```bash
mvn test
```

### Run Specific Test Class

```bash
mvn test -Dtest=EmployeeServiceTest
```

### Generate Test Reports

```bash
mvn test -P coverage
```

Test classes include:
- `EmployeeServiceTest` - Employee CRUD operations
- `ProductServiceTest` - Product management
- `CustomerServiceTest` - Customer operations

## ⚙️ Troubleshooting

### Issue: "Connection refused" - MySQL Error

**Solution:**
```bash
# Start MySQL service
net start MySQL80  # Windows
# or
service mysql start  # Linux
```

### Issue: Port 8080 already in use

**Solution:**
```bash
# Change port in application.properties
server.port=8081
```

### Issue: "Table doesn't exist" Error

**Solution:**
- Verify database schema is executed
- Check `spring.jpa.hibernate.ddl-auto=update` in properties

### Issue: Authentication Failed

**Solution:**
- Verify default user exists: `admin / admin123`
- Check database connection in properties
- Clear browser cache and cookies

## 🔒 Security Considerations

1. **Password Security**
   - Passwords are hashed using BCrypt
   - Change default credentials in production

2. **Session Management**
   - HTTP-only sessions
   - Session timeout: 30 minutes

3. **CSRF Protection**
   - CSRF tokens on all forms (Spring Security)

4. **SQL Injection Prevention**
   - Prepared statements via JPA
   - Input validation on all forms

5. **XSS Protection**
   - Bootstrap input escaping
   - Content Security Policy headers

## 🚀 Future Enhancements

- [ ] REST API with Swagger documentation
- [ ] React.js frontend replacement
- [ ] Advanced reporting and analytics
- [ ] Multi-language support
- [ ] Microservices architecture
- [ ] Real-time notifications
- [ ] Mobile app (iOS/Android)
- [ ] Payment gateway integration
- [ ] Email notifications
- [ ] Data export to PDF/Excel
- [ ] User activity audit logging
- [ ] Two-factor authentication
- [ ] Role-based access control (RBAC) enhancements
- [ ] File upload management
- [ ] Backup and disaster recovery

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Support

For issues, questions, or contributions:
1. Check the Troubleshooting section
2. Review application logs in `logs/` directory
3. Verify database connection and credentials

## 📞 Contact

**Developer**: Sharanya
**Email**: sharanya@businessmgmt.com
**Project**: Business Management Web Application v1.0.0

---

**Happy Building!** 🎉

For more information, refer to the [Spring Boot Documentation](https://spring.io/projects/spring-boot) and [MySQL Documentation](https://dev.mysql.com/doc/).
