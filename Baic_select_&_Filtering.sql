select * from customers;
select * from products;
select * from orders;
select * from orderdetails;

 # 1. Show all customers from India.
SELECT * 
FROM Customers
WHERE Country = 'India';

# 2. List all products in the Electronics category.
SELECT * 
FROM Products
WHERE Category = 'Electronics';

# 3. Display distinct product categories available.
select distinct category from products;

# 4. Find all orders shipped to United States.
SELECT *
FROM Orders
WHERE ShipCountry = 'USA';

# 5. Show top 10 most recent orders (by date).
SELECT *
FROM Orders
ORDER BY OrderDate DESC
LIMIT 10;

# 6. Retrieve customers who joined after 2023-01-01.
select * 
from customers 
where joindate > "2023-01-01";

# 7. List products with a price greater than 100.
select * 
from products
where unitprice > 100;

# 8. Show all orders placed before 2022-06-01.
select * 
from orders 
where orderdate < "2022-06-01";

# 9. Count the total number of customers.
select count(*) as total_number_of_customers 
from customers;

# 10. Display the number of products in each category.
select count(*) as number_of_products, category 
from products
group by category;


