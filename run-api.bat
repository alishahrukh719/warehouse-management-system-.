@echo off
set DB_USERNAME=root

echo Starting Warehouse Management API on http://localhost:8080
echo MySQL database: warehouse_db
set /p DB_PASSWORD=Enter your MySQL password for root: 
echo.

mvn spring-boot:run
pause
