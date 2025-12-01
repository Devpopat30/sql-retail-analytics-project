-- 51) Create a view named vCustomerSales that shows customer name, country, and total sales.
CREATE OR REPLACE VIEW vCustomerSales AS
SELECT c.CustomerID, c.CustomerName, c.Country,
       COALESCE(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)), 0) AS TotalSales
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
LEFT JOIN OrderDetails od ON o.OrderID = od.OrderID
LEFT JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName, c.Country;


-- 52) Create a view named vTopProducts showing top 10 products by revenue.
CREATE OR REPLACE VIEW vTopProducts AS
SELECT p.ProductID, p.ProductName,
       ROUND(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)),2) AS Revenue
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Revenue DESC
LIMIT 10;

-- 53) Insert a new customer record manually.
INSERT INTO Customers (CustomerID, CustomerName, Country, Email, JoinDate)
VALUES (101, 'Kabir', 'India', 'kabir.user504@example.com', '2025-08-14');

-- 54) Update a customer’s country from "UK" to "United Kingdom".
update customers 
set country = "United Kingdom" where country = "UK";

SET SQL_SAFE_UPDATES = 0;

-- 55) Delete an order detail where quantity = 0.
delete from orderdetails where quantity = 0;

-- 56) Add a new column PhoneNumber in Customers table.
alter table customers add column PhoneNumber int;

-- 57) Rename the column ProductName to Product_Title.
alter table products
change  column productname product_Title varchar(100);

-- 58) Add a CHECK constraint that ensures Quantity > 0.
alter table orderdetails
add constraint chq_quantity_positive
check (Quantity > 0);

-- 59) Create a backup table of all Orders made in 2024.
CREATE TABLE orders_backup_2024 AS
SELECT *
FROM orders
WHERE YEAR(orderdate) = 2024;

-- 60) Drop a view you created earlier.
drop view if exists vTopProducts;

