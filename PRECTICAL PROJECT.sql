CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(50),
    category_id INT,
    price INT,
    stock INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount INT,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY,
    order_id INT,
    shipping_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Books'),
(3,'Clothing');

INSERT INTO Products VALUES
(1,'Laptop',1,50000,10),
(2,'Mouse',1,500,20),
(3,'SQL Book',2,400,30),
(4,'T-Shirt',3,600,15);

INSERT INTO Customers VALUES
(1,'Amit','amit@gmail.com','Rajkot'),
(2,'Ravi','ravi@gmail.com','Surat'),
(3,'Neha','neha@gmail.com','Ahmedabad');

INSERT INTO Orders VALUES
(1,1,'2025-01-15',50000,'Delivered'),
(2,2,'2025-02-15',400,'Pending'),
(3,3,'2025-03-15',600,'Shipped');

INSERT INTO Order_Items VALUES
(1,1,1,1,50000),
(2,2,3,1,400),
(3,3,4,1,600);

INSERT INTO Payments VALUES
(1,1,'UPI','Paid'),
(2,2,'Cash','Pending'),
(3,3,'Card','Paid');

INSERT INTO Shipping VALUES
(1,1,'Delivered'),
(2,2,'Pending'),
(3,3,'Shipped');

INSERT INTO Products VALUES
(5,'Keyboard',1,1000,10);

UPDATE Products
SET price = 1200
WHERE product_id = 5;

DELETE FROM Products
WHERE product_id = 5;

SELECT * FROM Products
WHERE price > 500;

SELECT * FROM Orders
ORDER BY total_amount DESC
LIMIT 2;

SELECT customer_id, COUNT(*)
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) >= 1;

SELECT * FROM Products
WHERE price > 500 AND stock > 5;

SELECT * FROM Customers
WHERE city = 'Rajkot' OR city = 'Surat';

SELECT * FROM Products
WHERE NOT price = 500;

SELECT * FROM Products
ORDER BY price DESC;

SELECT customer_id, COUNT(*)
FROM Orders
GROUP BY customer_id;

SELECT SUM(total_amount) FROM Orders;

SELECT AVG(price) FROM Products;

SELECT MAX(price) FROM Products;

SELECT MIN(price) FROM Products;

SELECT COUNT(*) FROM Customers;

SELECT Products.name, Categories.category_name
FROM Products
INNER JOIN Categories
ON Products.category_id = Categories.category_id;

SELECT Customers.name, Orders.order_id
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

SELECT Products.name, Order_Items.order_id
FROM Products
RIGHT JOIN Order_Items
ON Products.product_id = Order_Items.product_id;

SELECT Customers.name, Orders.order_id
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id

UNION

SELECT Customers.name, Orders.order_id
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

SELECT * FROM Products
WHERE price > (
    SELECT AVG(price) FROM Products
);

SELECT CURDATE();

SELECT YEAR(order_date)
FROM Orders;

SELECT MONTH(order_date)
FROM Orders;

SELECT DATEDIFF('2025-03-20','2025-03-15');

SELECT UPPER(name)
FROM Customers;

SELECT LOWER(name)
FROM Customers;

SELECT LENGTH(name)
FROM Customers;

SELECT TRIM(name)
FROM Customers;

SELECT order_id, total_amount,
RANK() OVER (ORDER BY total_amount DESC)
AS order_rank
FROM Orders;

SELECT name, price,
CASE
    WHEN price > 10000 THEN 'Expensive'
    WHEN price > 1000 THEN 'Medium'
    ELSE 'Cheap'
END AS Product_Type
FROM Products;

SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;
SELECT * FROM Shipping;