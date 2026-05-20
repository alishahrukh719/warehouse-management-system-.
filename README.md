# Warehouse Management REST API

A complete beginner-friendly REST API project using Java 17, Spring Boot, Maven, MySQL, Spring Data JPA, Lombok, validation, and exception handling.

## Technology Stack

- Java 17
- Spring Boot
- Maven
- MySQL
- Spring Data JPA
- Lombok
- REST API
- Postman

## Final Project Structure

```text
warehouse-management-api/
  pom.xml
  database.sql
  src/
    main/
      java/
        com/
          warehouse/
            WarehouseManagementApiApplication.java
            config/
              AppConfig.java
            controller/
              CustomErrorController.java
              HomeController.java
              ProductController.java
            entity/
              Product.java
            exception/
              GlobalExceptionHandler.java
              ResourceNotFoundException.java
            repository/
              ProductRepository.java
            service/
              ProductService.java
      resources/
        application.properties
    test/
      java/
        com/
          warehouse/
            WarehouseManagementApiApplicationTests.java
```

## Database Setup in MySQL

Open MySQL Workbench, MySQL Shell, or the MySQL command line and run:

```sql
CREATE DATABASE warehouse_db;
USE warehouse_db;
```

Spring Boot can create the table automatically because `spring.jpa.hibernate.ddl-auto=update` is enabled. If you want to create it manually, run:

```sql
CREATE TABLE product (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(19, 2) NOT NULL
);
```

To verify saved data:

```sql
SELECT * FROM product;
```

## Application Properties

File: `src/main/resources/application.properties`

```properties
spring.application.name=warehouse-management-api

spring.datasource.url=jdbc:mysql://localhost:3306/warehouse_db?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=${DB_USERNAME:root}
spring.datasource.password=${DB_PASSWORD:}
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true

server.port=8080
```

Set your MySQL password with an environment variable:

```powershell
$env:DB_USERNAME="root"
$env:DB_PASSWORD="your_mysql_password"
```

## How to Install Maven

Maven is already available in this workspace under:

```text
.tools/apache-maven-3.9.9/bin/mvn.cmd
```

To install Maven globally on Windows:

1. Download Maven from `https://maven.apache.org/download.cgi`.
2. Extract it, for example to `C:\Program Files\Apache\maven`.
3. Add `C:\Program Files\Apache\maven\bin` to the Windows `Path`.
4. Open a new terminal and check:

```powershell
mvn -version
```

## How to Run in VS Code

1. Open VS Code.
2. Open the folder `warehouse-management-api`.
3. Install these VS Code extensions:
   - Extension Pack for Java
   - Spring Boot Extension Pack
4. Make sure MySQL is running.
5. Create the database `warehouse_db`.
6. Open the VS Code terminal.
7. Run:

```powershell
mvn spring-boot:run
```

If Maven is not installed globally, run the local Maven copy from the workspace root:

```powershell
..\\.tools\\apache-maven-3.9.9\\bin\\mvn.cmd spring-boot:run
```

The API starts at:

```text
http://localhost:8080
```

## Product APIs

### 1. Add Product

Method: `POST`

URL:

```text
http://localhost:8080/products
```

JSON Body:

```json
{
  "name": "Laptop",
  "quantity": 10,
  "price": 55000.00
}
```

Expected Response:

```json
{
  "id": 1,
  "name": "Laptop",
  "quantity": 10,
  "price": 55000.00
}
```

### 2. Get All Products

Method: `GET`

URL:

```text
http://localhost:8080/products
```

Expected Response:

```json
[
  {
    "id": 1,
    "name": "Laptop",
    "quantity": 10,
    "price": 55000.00
  }
]
```

### 3. Get Product By ID

Method: `GET`

URL:

```text
http://localhost:8080/products/1
```

Expected Response:

```json
{
  "id": 1,
  "name": "Laptop",
  "quantity": 10,
  "price": 55000.00
}
```

If the product does not exist:

```json
{
  "message": "Product not found with id: 1"
}
```

### 4. Update Product

Method: `PUT`

URL:

```text
http://localhost:8080/products/1
```

JSON Body:

```json
{
  "name": "Laptop",
  "quantity": 15,
  "price": 53000.00
}
```

Expected Response:

```json
{
  "id": 1,
  "name": "Laptop",
  "quantity": 15,
  "price": 53000.00
}
```

### 5. Delete Product

Method: `DELETE`

URL:

```text
http://localhost:8080/products/1
```

Expected Response:

```text
204 No Content
```

## Validation Examples

Invalid request:

```json
{
  "name": "",
  "quantity": -5,
  "price": 0
}
```

Expected Response:

```json
{
  "message": "Product name is required"
}
```

## What Each File Does

`pom.xml` contains Maven project settings and dependencies such as Spring Web, Spring Data JPA, MySQL Driver, Lombok, and Validation.

`application.properties` contains the MySQL connection, Hibernate settings, SQL logging, and server port.

`WarehouseManagementApiApplication.java` is the main class that starts the Spring Boot application.

`entity/Product.java` represents the `product` table in MySQL. It uses `@Entity`, validation annotations, and Lombok.

`repository/ProductRepository.java` uses Spring Data JPA to provide database methods like `save`, `findAll`, `findById`, and `delete`.

`service/ProductService.java` contains the business logic for adding, reading, updating, and deleting products.

`controller/ProductController.java` exposes REST API endpoints using `@RestController`, `ResponseEntity`, and request mappings.

`exception/ResourceNotFoundException.java` is thrown when a product id is not found.

`exception/GlobalExceptionHandler.java` converts validation and not-found errors into clean JSON responses.

`config/AppConfig.java` is a beginner-friendly place for future shared Spring configuration.

`database.sql` contains SQL commands for creating the database and product table manually.

## API Summary

```text
POST   /products       Add a product
GET    /products       Get all products
GET    /products/{id}  Get one product by id
PUT    /products/{id}  Update a product
DELETE /products/{id}  Delete a product
```
