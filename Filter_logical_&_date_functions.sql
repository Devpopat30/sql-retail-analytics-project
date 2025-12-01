select * from customers;
select * from products;
select * from orders;
select * from orderdetails;

# 31. Show orders placed in the year 2023.
select * from orders 
where year(orderdate)=2023;

# 32. Find customers who joined between 2021-01-01 and 2022-12-31.
select * from customers 
where joindate between 2021-01-01 and 2022-12-31;

# 33. Display customers whose name starts with the letter 'A'.
select * from customers 
where customername like "A%";

# 34. List all products whose name contains "Pro".
select * from products 
where ProductName like '%Pro%';

# 35. Show orders placed on weekends.
select * from orders 
where dayofweek(orderdate) in (1,7);

# 36. Get month and year from each order date.
select month(orderdate) as month, year(orderdate), orderdate as year from orders;

# 37. Find customers from countries starting with 'C'.
select * from customers 
where country like 'C%';

# 38. Show all orders with discounts greater than 0.1 (10%).
SELECT DISTINCT o.OrderID, o.OrderDate, o.CustomerID
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE od.Discount > 0.10;


# 39. Find orders where total value > 1000.
SELECT o.OrderID,
       ROUND(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)),2) AS OrderTotal
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY o.OrderID
HAVING OrderTotal > 1000;

# 40. Show customers whose emails contain "gmail".
select * from customers 
where email like '%gmail%';


    
