-- 41) Find the product(s) with the highest price.
select * from products 
where unitprice = (select max(UnitPrice) from products);


-- 42) Find the most frequently ordered product (by quantity).
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantity DESC
LIMIT 1;

-- 43) Customers who have placed more orders than the average number of orders per customer.
select c.customername, count(o.orderid) as Totalorders from 
customers c join orders o
using (customerid)
group by c.customername
having count(o.orderid)>
(select avg(ordercount) from (select count(orderid) as ordercount
from orders
group by customerid ) as sub );


-- 44) Find products ordered by customers from Germany.
SELECT DISTINCT p.ProductID, p.ProductName
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE c.Country = 'Germany';

-- 45) Customers who have ordered products from at least 3 different categories.
select c.customername, o.customerid, count( distinct(category)) as categorycount
from customers join orders using (customerid)
join orderdetails using (orderid)
join products using (productid)
group by c.customername, o.customerid
having categorycount >= 3;


-- 46) Total number of unique products ordered per country.
SELECT o.ShipCountry, COUNT(DISTINCT od.ProductID) AS UniqueProductsOrdered
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY o.ShipCountry
ORDER BY UniqueProductsOrdered DESC;


-- 47) Orders where total order value > average order value.
WITH OrderTotals AS (
    SELECT o.OrderID,
           SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)) AS OrderTotal
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY o.OrderID
)
SELECT *
FROM OrderTotals
WHERE OrderTotal > (SELECT AVG(OrderTotal) FROM OrderTotals);


-- 48) Show the top 3 customers per country (by total revenue).
WITH customer_total as (select c.customerid, c.customername, c.country,
SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)) AS TotalRevenue
from customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY c.CustomerID, c.CustomerName, c.Country
)
select country, customerid, customername, totalrevenue
from(select *, ROW_NUMBER() OVER (PARTITION BY Country ORDER BY TotalRevenue DESC) AS rn
FROM customer_total
) t
where rn <= 3
order by country, totalrevenue desc;

-- 49) Find all orders containing products with above-average price.
select distinct o.orderid 
from orders o join orderdetails od using (orderid)
join products p using (productid)
where p.unitprice > (select avg(unitprice)from products);


-- 50) Get customers whose total spending > average spending of all customers.
CREATE VIEW CustomerTotals AS
SELECT 
    c.CustomerID,
    c.CustomerName,
    ROUND(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)), 2) AS TotalSpent
FROM customers c
JOIN orders o USING (CustomerID)
JOIN orderdetails od USING (OrderID)
JOIN products p USING (ProductID)
GROUP BY c.CustomerID, c.CustomerName;

SELECT ct.CustomerID, ct.CustomerName, ct.TotalSpent
FROM CustomerTotals ct
WHERE ct.TotalSpent > (SELECT AVG(TotalSpent) FROM CustomerTotals)
ORDER BY ct.TotalSpent DESC;




