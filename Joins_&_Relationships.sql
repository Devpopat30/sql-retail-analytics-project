# 11. Show customer name, order ID, and order date for each order.
SELECT c.CustomerName, o.OrderID, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;

# 12. Display product name, quantity, and discount for each order.
SELECT o.OrderID, p.ProductName, od.Quantity, od.Discount
FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Products p ON od.ProductID = p.ProductID;
    

# 13. Find total quantity ordered for each product.
select sum(quantity), productname, productid 
from OrderDetails JOIN Products USING (ProductID)
group by productname;

# 14. List all customers who have placed at least one order.
SELECT DISTINCT c.CustomerID, c.CustomerName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

# 15. Show all customers who have not placed any order.
select customerid, customername, orderid from customers left join orders
using (customerid)
where orderid is null;

# 16. Display all products that have never been ordered.
select productname, productid, orderid from products left join orderdetails
using (productid)
where orderid is null;

# 17. Show all orders along with customer country and shipping country.
select orderid, country, shipcountry from orders join customers
using(customerid);

# 18. List top 10 customers by number of orders placed.
select customername, customerid, count(orderid) as orders
 from customers
join orders using (customerid)
group by (customername)
order by count(orderid) desc
limit 10;

# 19. Find total revenue per order (Quantity * UnitPrice * (1 - Discount)).
SELECT o.OrderID,
       SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)) AS OrderRevenue
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY o.OrderID;


# 20. Show total revenue per customer.
SELECT 
    c.CustomerID,
    c.CustomerName,
    ROUND(SUM(od.Quantity * p.UnitPrice * (1 - od.Discount)), 2) AS TotalRevenue
FROM 
    Customers c
JOIN 
    Orders o USING (CustomerID)
JOIN 
    OrderDetails od USING (OrderID)
JOIN 
    Products p USING (ProductID)
GROUP BY 
    c.CustomerID, c.CustomerName
ORDER BY 
    TotalRevenue DESC;
    
    

     