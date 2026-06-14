# Food_Delivery_Analytics_SQL

## Project Overview

This project analyzes food delivery order data using SQL to answer business questions related to customer acquisition, customer behavior, and growth strategies.
The analysis focuses on extracting insights from customer order patterns using SQL queries and window functions.

---

## Dataset

The dataset contains food delivery order details including:

- Order ID
- Customer Code
- Order Date/Time
- Restaurant ID
- Cuisine
- Order Status
- Promo Code Name

---

## Tools Used

- SQL Server
- SQL

---

## Business Questions Solved

### 1. Top Outlet by Cuisine Type

- Identified the top-performing outlet for each cuisine type based on the number of orders.
- Used ranking techniques without using `TOP` or `LIMIT`.

### 2. Daily New Customer Acquisition

- Calculated the number of new customers acquired each day.
- Identified customers based on their first order date.

### 3. One-Time Customers Acquired in January 2025

- Found customers who were acquired in January 2025.
- Identified customers who placed only one order and did not return.

### 4. Customer Re-engagement Analysis

- Identified customers who:
  - Were acquired around one month ago.
  - Have not placed an order in the last 7 days.
  - Used a promotional code on their first order.

### 5. Third Order Customer Trigger Analysis

- Created a query to identify customers after every third order.
- Used window functions to assign order sequence numbers for each customer.

### 6. Customer Acquisition Without Promo Analysis

- Calculated the percentage of customers originally acquired in January 2025.
- Focused on customers whose first order was placed without a promo code.

---

## SQL Concepts Used

- Aggregate Functions (`COUNT`, `MIN`, `MAX`)
- GROUP BY
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
    - `ROW_NUMBER()`
    - `RANK()`
- CASE Statements
- Date Functions
- Filtering and Conditional Logic

---

## Key Learnings

Through this project, I practiced solving real-world business problems using SQL, including customer acquisition analysis, retention analysis, and identifying customer engagement opportunities.
