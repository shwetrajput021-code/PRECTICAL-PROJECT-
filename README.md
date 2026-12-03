🛒 E-Commerce Database Management System

MySQL Database Project

A simple and practical E-Commerce Database Management System built using MySQL. This project manages products, customers, orders, payments, categories, and shipping information using SQL queries.

---

📌 Project Overview

The E-Commerce Database Management System is designed to store and manage online shopping data efficiently.

It demonstrates the practical implementation of SQL concepts such as database creation, table relationships, CRUD operations, joins, subqueries, aggregate functions, and window functions.

🎯 Project Objectives

- Manage product and category information.
- Store customer details.
- Maintain customer orders.
- Track order items and quantities.
- Manage payment information.
- Track shipping status.
- Retrieve useful business information using SQL queries.

🗄️ Database Structure

Database Name: "ecommerce"

The project contains 7 tables:

Table Name| Description
Categories| Stores product categories
Products| Stores product details
Customers| Stores customer information
Orders| Stores customer orders
Order_Items| Stores ordered products
Payments| Stores payment details
Shipping| Stores shipping information

⚙️ Technologies Used

- MySQL
- SQL
- MySQL Workbench

📚 SQL Concepts Covered

This project includes the following SQL concepts:

1. CREATE DATABASE
2. CREATE TABLE
3. INSERT INTO
4. UPDATE
5. DELETE
6. WHERE, HAVING and LIMIT
7. AND, OR and NOT
8. ORDER BY and GROUP BY
9. Aggregate Functions (SUM, AVG, MAX, MIN, COUNT)
10. INNER JOIN
11. LEFT JOIN
12. RIGHT JOIN
13. FULL OUTER JOIN using UNION
14. Subqueries
15. Date Functions
16. String Functions
17. Window Functions (RANK)
18. CASE Expression

🔗 Table Relationships

- Categories → Products
- Customers → Orders
- Orders → Order_Items
- Products → Order_Items
- Orders → Payments
- Orders → Shipping

Primary Keys and Foreign Keys are used to maintain relationships between tables.

🚀 How to Run This Project

Step 1: Install MySQL or MySQL Workbench.

Step 2: Open MySQL Workbench.

Step 3: Create a new SQL query tab.

Step 4: Copy the SQL source code into the query editor.

Step 5: Execute the complete SQL script.

Step 6: Run SELECT queries to view the database records.

📊 Sample Database Information

Information| Value
Categories| 3
Products (initial)| 4
Customers| 3
Orders| 3
Order Items| 3
Payments| 3
Shipping Records| 3

💡 Key Learning Outcomes

Through this project, I practiced:

- Designing relational databases.
- Creating tables with primary and foreign keys.
- Performing CRUD operations.
- Writing SQL queries.
- Understanding different types of JOINs.
- Analyzing business data.
- Using aggregate and window functions.

👨‍💻 Author

Shwet Dodiya

B.Com Student | Data Analytics Learner

Skills: MySQL | SQL | Data Analytics

---

⭐ If you find this project useful, feel free to explore and learn from it!

This project is created for educational and practical SQL learning purposes.
