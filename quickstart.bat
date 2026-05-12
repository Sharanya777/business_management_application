@echo off
REM Quick Start Script for Business Management Web Application - Windows

echo.
echo ======================================================
echo Business Management Web Application - Quick Start
echo ======================================================
echo.

REM Check Java
echo Checking Java...
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java 17 is required but not installed.
    exit /b 1
)
echo OK - Java found

REM Check Maven
echo.
echo Checking Maven...
mvn --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven is required but not installed.
    exit /b 1
)
echo OK - Maven found

REM Check MySQL
echo.
echo Checking MySQL...
mysql --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: MySQL is required but not installed.
    exit /b 1
)
echo OK - MySQL found

REM Build
echo.
echo Building application...
call mvn clean install

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Build failed!
    exit /b 1
)

echo.
echo ======================================================
echo SETUP COMPLETE!
echo ======================================================
echo.
echo Next Steps:
echo 1. Set up MySQL database:
echo    mysql -u root -p 
echo    source database\schema.sql
echo.
echo 2. Update database credentials in:
echo    src\main\resources\application.properties
echo.
echo 3. Run the application:
echo    mvn spring-boot:run
echo.
echo 4. Access the application:
echo    http://localhost:8080/business-app
echo.
echo 5. Login with:
echo    Username: admin
echo    Password: admin123
echo.
echo ======================================================
echo.
pause
