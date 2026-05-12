#!/bin/bash
# Quick Start Script for Business Management Web Application

echo "======================================================"
echo "Business Management Web Application - Quick Start"
echo "======================================================"
echo ""

# Check Java
echo "✓ Checking Java..."
java -version
if [ $? -ne 0 ]; then
    echo "✗ Java 17 is required but not installed."
    exit 1
fi

# Check Maven
echo ""
echo "✓ Checking Maven..."
mvn --version
if [ $? -ne 0 ]; then
    echo "✗ Maven is required but not installed."
    exit 1
fi

# Check MySQL
echo ""
echo "✓ Checking MySQL..."
mysql --version
if [ $? -ne 0 ]; then
    echo "✗ MySQL is required but not installed."
    exit 1
fi

# Build
echo ""
echo "✓ Building application..."
mvn clean install

if [ $? -ne 0 ]; then
    echo "✗ Build failed!"
    exit 1
fi

echo ""
echo "======================================================"
echo "✅ Setup Complete!"
echo "======================================================"
echo ""
echo "Next Steps:"
echo "1. Set up MySQL database:"
echo "   mysql -u root -p < database/schema.sql"
echo ""
echo "2. Update database credentials in:"
echo "   src/main/resources/application.properties"
echo ""
echo "3. Run the application:"
echo "   mvn spring-boot:run"
echo ""
echo "4. Access the application:"
echo "   http://localhost:8080/business-app"
echo ""
echo "5. Login with:"
echo "   Username: admin"
echo "   Password: admin123"
echo ""
echo "======================================================"
