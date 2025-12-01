# Retail SQL Analysis Project  
This project contains a collection of SQL queries built using a retail dataset imported from four CSV files:

- **customers.csv**  
- **orders.csv**  
- **orderdetails.csv**  
- **products.csv**

The project demonstrates skills in **data modeling, joins, filtering, aggregation, grouping, subqueries, constraints, DDL/DML operations, and analytical SQL**.  

All SQL scripts are organized into separate files based on topic, and each file answers a specific category of business questions related to customer behavior, sales analysis, product performance, and operational insights.

---


# 📘 **Dataset Overview**
The retail dataset contains the following tables:

### **1. Customers**
- CustomerID  
- CustomerName  
- Country  
- Email  
- JoinDate  

### **2. Products**
- ProductID  
- ProductName  
- Category  
- UnitPrice  

### **3. Orders**
- OrderID  
- CustomerID  
- OrderDate  
- ShipCountry  

### **4. OrderDetails**
- OrderDetailID  
- OrderID  
- ProductID  
- Quantity  
- Discount  

These four tables are used throughout the SQL files to extract deep retail insights.

---

# 📑 **Description of Each SQL File & Business Insights**

---

## **1️⃣ Create_tables.sql**  
**Purpose:** Database schema creation (RetailDB) and defining table structures.  
**Key tasks included:**  
- Creating base tables with primary keys.  
- Adding foreign key relationships (Customers → Orders → OrderDetails → Products).  
- Altering column names & data types.  
- Adding new fields (e.g., Total_Value).  

**Business Value:**  
Creates a normalized relational database to ensure **clean, structured, query-ready data**.

---

## **2️⃣ Baic_select_&_Filtering.sql**  
**Purpose:** Basic SELECT statements + simple filters to explore raw data.  
**Business Questions Answered:**

- *Which customers are from a specific country?*  
- *What products belong to a certain category?*  
- *Which orders were most recent?*  
- *How many customers exist?*  
- *How many products belong to each category?*

**Business Insights Provided:**  
These basic filtering queries help identify **customer demographics**, **product distribution**, and **order history patterns**, supporting early exploratory data analysis (EDA).

---

## **3️⃣ Filter_logical_&_date_functions.sql**  
**Purpose:** Date functions, pattern matching, logical conditions.  
**Business Questions Answered:**

- *How many orders were placed in 2023?*  
- *Which customers joined between two dates?*  
- *Which product names contain specific keywords?*  
- *Which orders applied high discounts?*  
- *Which emails contain “gmail”?*  
- *Orders with total value > 1000*

**Business Insights Provided:**  
Enables understanding of **seasonality**, **customer acquisition periods**, **product search patterns**, and **high-value orders**, helping marketing and operations teams with segmentation.

---

## **4️⃣ Joins_&_Relationships.sql**  
**Purpose:** Using INNER, LEFT joins to combine multiple tables.  
**Business Questions Answered:**

- *Which customers placed orders and what did they order?*  
- *Which products have never been ordered?*  
- *Who are the top customers by total orders?*  
- *Revenue per customer or per order*  
- *Which customers have never made a purchase?*

**Business Insights Provided:**  
Reveals **customer purchase behavior**, **inactive customers**, **top performing products**, and **revenue-generating customers**, supporting CRM and retention strategies.

---

## **5️⃣ Aggregations_&_Grouping.sql**  
**Purpose:** SUM, AVG, COUNT, GROUP BY analysis.  
**Business Questions Answered:**

- *Total sales per country*  
- *Average order value per customer*  
- *Orders per month*  
- *Top 5 products by revenue*  
- *Average quantity per product*  
- *Distinct customers ordering each category*  

**Business Insights Provided:**  
Generates powerful KPIs such as **monthly sales trends**, **country-wise revenue**, **product category performance**, and **highest-spending customers**, helping business managers with forecasting & strategic planning.

---

## **6️⃣ Subqueries_&_Advanced_joins.sql**  
**Purpose:** Subqueries, CTEs, window functions, complex joins.  
**Business Questions Answered:**

- *Which products are highest priced?*  
- *Which product is ordered the most?*  
- *Which customers order more than the average customer?*  
- *Top 3 customers per country*  
- *Orders containing above-average priced items*  
- *Customers with total spending > average spending*

**Business Insights Provided:**  
Delivers **advanced analytics** like:  
- Market basket trends  
- Customer segmentation (high-value customers)  
- Cross-country performance  
- Product demand forecasting  
- Pricing analysis  

These queries mimic real business intelligence tasks.

---

## **7️⃣ DDL_DML_Constraint_&_views.sql**  
**Purpose:** Table alterations, inserts, updates, deletes, views, constraints.  
**Business Tasks Covered:**  
- Creating analytical views:  
  - `vCustomerSales` → customer-wise total sales  
  - `vTopProducts` → top 10 revenue-generating products  
- Updating customer information  
- Deleting invalid data  
- Adding CHECK constraints  
- Creating backup tables  

**Business Insights Provided:**  
These actions ensure **data integrity**, **data consistency**, and create **ready-made analytical layers** for BI tools.

---

# 🚀 **Skills Demonstrated Through This Project**

### ✔ SQL Fundamentals  
SELECT, WHERE, GROUP BY, ORDER BY, LIMIT  

### ✔ Intermediate SQL  
JOINS, aggregations, DISTINCT, HAVING  

### ✔ Advanced SQL  
Subqueries, CTEs, window functions, views, constraints  

### ✔ Database Management  
Creating schemas, defining relationships, altering structures  

### ✔ Business Analytics  
Revenue analysis, customer segmentation, product performance insight, operational reporting  

---
