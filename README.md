# ONLINE STORE Database.
### DEV1002 ASSIGNMENT 01 - Databases & Servers

Created by Zali Bartholomew 
2025

## Description
This project demonstrates a fully normalized PostgreSQL database for an online store.
The database is designed in **Third Normal Form (3NF)** and includes the following tables:

- `Customers` – stores customer information
- `Categories` – stores product categories
- `Products` – stores product details, linked to categories
- `Orders` – stores order information, linked to customers
- `OrderDetails` – junction table linking orders and products with quantities
- `Payments` – stores payment information, linked to orders

The project includes sample data inserts, queries for various operations, and demonstrates relationships and foreign-key constraints between tables.

---

## Features

- Create a normalized 3NF database schema
- Insert sample data into all tables
- Query a single table for a record
- Query multiple joined tables for meaningful information
- Insert records, including those with foreign-key relationships
- Update and delete records safely
- Order and filter data
- Aggregate data (e.g., total items per order)


---

## Technologies

- **PostgreSQL** - relational database management system
- **SQL** - schema creation, data insertion, and querying
- **VS Code** - development and query testing
- **PostgreSQL VS Code Extension** - to run queries and view results

---

## Setup Instructions

1. Install PostgreSQL on your machine.
2. Open VS Code and install the PostgreSQL extension.
3. Connect to your PostgreSQL server with your username and password.
4. Create the database:

```sql
CREATE DATABASE OnlineStore;
```

5. Open schema.sql and sample_data.sql and run all code to:
- Create tables (Customers, Categories, Products, Orders, OrderDetails, Payments)
- Insert sample data into each table

6. Open queries.sql and run the queries to test functionality

## Sample Data
Some sample data included in the project:

| customer_id | first_name | last_name | email                   | address         |
|------------|------------|-----------|------------------------|----------------|
| 1          | Sarah      | Brown     | sarahbrown@email.com   | 10 Oak Street  |
| 2          | Jack       | Smith     | jacksmith@email.com    | 31 Cedar Road  |
| 3          | Margaret   | Jones     | margaret@email.com     | 20 Sand Street |

### Example Queries: 

Query a single record from Customers:

```sql
SELECT * FROM Customers WHERE customer_id = 1;
```

Query joined tables for an order:

```sql
SELECT o.order_id, c.first_name, c.last_name, p.product_name, od.quantity
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
WHERE o.order_id = 1; 
```

Delete a record from a table:
```sql
DELETE FROM Products
WHERE product_name = 'Socks';
```

Insert a record into a table:
```sql
INSERT INTO Categories (category_name)
VALUES ('Books');
```

## Conclusion

This project demonstrates the design and implementation of a fully normalised PostgreSQL database for an online store. It highlights:

- Creating tables in 3NF to maintain data integrity
- Inserting, updating, and deleting records safely
- Querying both single and joined tables to extract meaningful information
- Using aggregate functions, ordering and filtering to analyse data

By completing this project, you gain practical exprience in database design, working with foreign-key relationships, and writing SQL queries that provide actionable insights.

Future enhancements could include adding more complex queries, stored procedures, or additional tables for inventory management and customer reviews.
