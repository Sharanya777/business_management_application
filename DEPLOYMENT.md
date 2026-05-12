# DEPLOYMENT GUIDE - Business Management Web Application

## Quick Start Deployment

### Prerequisites
- Java 17 JDK
- Maven 3.9+
- MySQL 8.0+
- Apache Tomcat 10.x (optional)

### Steps

#### 1. Clone Project
```
cd d:\Internship_Project\business-management-app
```

#### 2. Configure Database
- Update `src/main/resources/application.properties` with MySQL credentials
- Execute `database/schema.sql` in MySQL

#### 3. Build
```
mvn clean package
```

#### 4. Run
- **With Maven**: `mvn spring-boot:run`
- **With JAR**: `java -jar target/business-management-app-1.0.0-PRODUCTION.war`
- **With Tomcat**: Copy WAR to webapps folder

#### 5. Access
Open: http://localhost:8080/business-app

### Login Credentials
- Username: admin
- Password: admin123

---

## Production Deployment Checklist

- [ ] Java 17 JDK installed
- [ ] MySQL 8.0+ configured
- [ ] Database schema created
- [ ] application.properties updated
- [ ] SSL certificates configured
- [ ] Logging configured
- [ ] Backup strategy planned
- [ ] Monitoring setup
- [ ] Firewall rules configured
- [ ] Load balancer configured (if needed)

---

## Deployment Architecture

```
Client (Browser)
    ↓
Load Balancer (Optional)
    ↓
Web Server (Tomcat/Java)
    ↓
Spring Boot Application
    ↓
MySQL Database
```

---

For detailed instructions, see README.md
