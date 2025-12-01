select * from customers;
select * from products;
select * from orders;
select * from orderdetails;

# 21. Calculate total sales per country.
select c.country as customer_country,ROUND(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)), 2) AS TotalRevenue 
from customers c join orders o using (customerid)
join orderdetails od using (orderid)
join products p using (productid)
group by (customer_country);

# 22. Find average order value per customer.
SELECT c.CustomerID, c.CustomerName,
       AVG(OrderValue) AS AvgOrderValue
FROM (
    SELECT o.OrderID, o.CustomerID,
           SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)) AS OrderValue
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY o.OrderID, o.CustomerID
) AS OrderSummary
JOIN Customers c ON OrderSummary.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY AvgOrderValue DESC;

# 23. Count how many orders were made each month.
SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Month, COUNT(*) AS OrdersCount
FROM Orders
GROUP BY Month
ORDER BY Month;

# 24. Get the highest and lowest product price.
select max(unitprice) as highest_price, min(unitprice) as lowest_price
from products;

# 25. Find average discount applied across all orders.
select avg(discount) as average_discount 
from orderdetails;

# 26. Show top 5 products by total revenue.
select ROUND(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)), 2) AS TotalRevenue, p.productname
from products p join orderdetails od
using (productid)
group by(p.productname)
order by(TotalRevenue) desc
limit 5;


# 27. Calculate total revenue per category.
select ROUND(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)), 2) AS TotalRevenue, p.category
from products p join orderdetails od using (productid)
group by(p.category);

# 28. Get the number of distinct customers who ordered each category.
SELECT p.Category, COUNT(DISTINCT o.CustomerID) AS DistinctCustomers
FROM orderdetails od
JOIN orders o USING (OrderID)
JOIN products p USING (ProductID)
GROUP BY p.Category;
    
# 29. Find the customer who has spent the most overall.
SELECT c.CustomerID, c.CustomerName,
       SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 1;

# 30. Find average quantity per product ordered.
SELECT p.ProductID, p.ProductName, AVG(od.Quantity) AS AvgQuantity
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY AvgQuantity DESC;

