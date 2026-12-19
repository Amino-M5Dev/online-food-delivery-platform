-- 03_queries.sql (simplified version) : 15 queries for the Online Food Delivery Platform (PostgreSQL / Supabase)
-- Run each query separately: select one query and press Run, because Supabase shows only the last result.
 
-- ===== Q1: Menu catalogue of Kyrenia restaurants =====
-- Member 1 (Database Design)
-- Objective: Show customers every available menu item of the restaurants located in Kyrenia.
-- Concepts: INNER JOIN, WHERE, ORDER BY
SELECT r.name AS restaurant, m.item_name, m.category, m.price
FROM restaurants r
INNER JOIN menu_items m ON m.restaurant_id = r.restaurant_id
WHERE r.city = 'Kyrenia' AND m.is_available = true
ORDER BY r.name, m.price DESC;
 
-- ===== Q2: Latest 10 orders with customer and restaurant =====
-- Member 1 (Database Design)
-- Objective: Let management see the most recent orders together with who ordered and from where.
-- Concepts: Three-table JOIN, ORDER BY, LIMIT, DATE()
SELECT o.order_id, c.full_name AS customer, r.name AS restaurant,
       DATE(o.order_date) AS order_date, o.status
FROM orders o
JOIN customers c   ON c.customer_id   = o.customer_id
JOIN restaurants r ON r.restaurant_id = o.restaurant_id
ORDER BY o.order_date DESC
LIMIT 10;
 
-- ===== Q3: Number of menu items per restaurant =====
-- Member 1 (Database Design)
-- Objective: Find which restaurants offer the largest menu.
-- Concepts: LEFT JOIN, COUNT, GROUP BY, ORDER BY
SELECT r.name AS restaurant, COUNT(m.item_id) AS menu_items
FROM restaurants r
LEFT JOIN menu_items m ON m.restaurant_id = r.restaurant_id
GROUP BY r.name
ORDER BY menu_items DESC, r.name;
 
-- ===== Q4: Orders by status =====
-- Member 2 (Data Population)
-- Objective: Count how many orders are in each status (includes the total of completed orders).
-- Concepts: COUNT, GROUP BY, ORDER BY
SELECT status, COUNT(*) AS number_of_orders
FROM orders
GROUP BY status
ORDER BY number_of_orders DESC;
 
-- ===== Q5: Available expensive menu items =====
-- Member 2 (Data Population)
-- Objective: List available menu items priced above 10, most expensive first.
-- Concepts: WHERE with AND, ORDER BY
SELECT item_name, category, price
FROM menu_items
WHERE is_available = true AND price > 10
ORDER BY price DESC, item_name;
 
-- ===== Q6: Orders placed in November 2026 =====
-- Member 2 (Data Population)
-- Objective: Show all orders of one month to review monthly activity.
-- Concepts: Date range filter, ORDER BY
SELECT order_id, customer_id, restaurant_id, order_date, status
FROM orders
WHERE order_date >= '2026-11-01' AND order_date < '2026-12-01'
ORDER BY order_date;
 
-- ===== Q7: Restaurant revenue ranking (delivered orders) =====
-- Member 3 (Advanced SQL)
-- Objective: Find which restaurants earn the most revenue (ranked by revenue) and keep only those above 60.
-- Concepts: JOIN, SUM, COUNT, GROUP BY, HAVING, ORDER BY
SELECT r.name AS restaurant,
       COUNT(DISTINCT o.order_id)       AS delivered_orders,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM restaurants r
JOIN orders o       ON o.restaurant_id = r.restaurant_id
JOIN order_items oi ON oi.order_id     = o.order_id
WHERE o.status = 'Delivered'
GROUP BY r.name
HAVING SUM(oi.quantity * oi.unit_price) > 60
ORDER BY revenue DESC;
 
-- ===== Q8: Customers who have never placed an order =====
-- Member 3 (Advanced SQL)
-- Objective: Identify registered customers with no orders, for a marketing campaign.
-- Concepts: Subquery with NOT IN
SELECT customer_id, full_name, email, city
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders)
ORDER BY customer_id;
 
-- ===== Q9: Orders above the average order value =====
-- Member 3 (Advanced SQL)
-- Objective: Find large orders whose total is higher than the average order total.
-- Concepts: JOIN, subquery with AVG, ORDER BY
SELECT o.order_id, c.full_name AS customer, p.amount AS order_total
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN payments p  ON p.order_id    = o.order_id
WHERE p.amount > (SELECT AVG(amount) FROM payments)
ORDER BY order_total DESC, o.order_id;
 
-- ===== Q10: Monthly revenue and month-over-month growth =====
-- Member 4 (Advanced SQL and Testing)
-- Objective: Show revenue per month of delivered orders and the percentage change from the previous month.
-- Concepts: JOIN, GROUP BY, TO_CHAR (date), SUM, COUNT, ROUND (numeric)
SELECT TO_CHAR(o.order_date, 'YYYY-MM')      AS month,
       COUNT(DISTINCT o.order_id)             AS orders,
       SUM(oi.quantity * oi.unit_price)       AS revenue,
       ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY month;
 
-- ===== Q11: Delayed deliveries and delay level =====
-- Member 4 (Advanced SQL and Testing)
-- Objective: List deliveries that took longer than estimated and classify how late they were.
-- Concepts: EXTRACT, interval arithmetic, ROUND, CASE
SELECT order_id, driver_name, estimated_minutes,
       ROUND(EXTRACT(EPOCH FROM (delivered_at - assigned_at)) / 60)                      AS actual_minutes,
       ROUND(EXTRACT(EPOCH FROM (delivered_at - assigned_at)) / 60) - estimated_minutes  AS minutes_late,
       CASE WHEN delivered_at - assigned_at >= (estimated_minutes + 15) * INTERVAL '1 minute'
            THEN 'Very late' ELSE 'Slightly late' END AS delay_level
FROM deliveries
WHERE delivered_at - assigned_at > estimated_minutes * INTERVAL '1 minute'
ORDER BY minutes_late DESC, order_id;
 
-- ===== Q12: Customer profile formatting with string functions =====
-- Member 4 (Advanced SQL and Testing)
-- Objective: Prepare clean customer labels: upper-case names, first names, e-mail domains and customer codes.
-- Concepts: UPPER, LENGTH, LEFT, CONCAT, TO_CHAR
SELECT customer_id,
       UPPER(full_name)                                   AS name_upper,
       LENGTH(full_name)                                  AS name_length,
       CONCAT(UPPER(LEFT(city, 3)), '-', customer_id)     AS customer_code,
       TO_CHAR(registered_at, 'DD Mon YYYY')              AS registered_on
FROM customers
ORDER BY customer_id;
 
-- ===== Q13: Customers living in Kyrenia =====
-- Member 5 (Documentation and Basic SQL)
-- Objective: List the customers of one city for local promotions.
-- Concepts: SELECT, WHERE, ORDER BY
SELECT customer_id, full_name, phone, address
FROM customers
WHERE city = 'Kyrenia'
ORDER BY full_name;
 
-- ===== Q14: Five most expensive menu items =====
-- Member 5 (Documentation and Basic SQL)
-- Objective: Show the five highest-priced dishes on the platform.
-- Concepts: SELECT, ORDER BY DESC, LIMIT
SELECT item_name, category, price
FROM menu_items
ORDER BY price DESC, item_name
LIMIT 5;
 
-- ===== Q15: Payment summary by method (paid payments) =====
-- Member 5 (Documentation and Basic SQL)
-- Objective: Compare how much money each payment method brings in.
-- Concepts: COUNT, SUM, AVG, MIN, MAX, ROUND, GROUP BY, WHERE
SELECT method,
       COUNT(*)            AS payments,
       SUM(amount)         AS total_amount,
       ROUND(AVG(amount),2) AS average_amount,
       MIN(amount)         AS smallest,
       MAX(amount)         AS largest
FROM payments
WHERE status = 'Paid'
GROUP BY method
ORDER BY total_amount DESC;
 