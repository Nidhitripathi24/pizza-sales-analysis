/* ============================================================
   PIZZA SALES ANALYSIS PROJECT
   PHASE 3 - SQL SALES ANALYSIS
   Database: pizza_sales
   ============================================================ */

USE pizza_sales;


/* ============================================================
   SECTION 1 - BASIC DATA CHECK
   ============================================================ */


/* Query 1 - Check Orders */

SELECT *
FROM orders
LIMIT 10;


/* Query 2 - Check Order Details */

SELECT *
FROM order_details
LIMIT 10;


/* Query 3 - Check Pizzas */

SELECT *
FROM pizzas
LIMIT 10;


/* Query 4 - Check Pizza Types */

SELECT *
FROM pizza_types
LIMIT 10;


/* ============================================================
   SECTION 2 - BASIC KPIs
   ============================================================ */


/* Query 5 - Total Number of Orders */

SELECT
    COUNT(*) AS total_orders
FROM orders;


/* Query 6 - Total Pizzas Sold */

SELECT
    SUM(quantity) AS total_pizzas_sold
FROM order_details;


/* Query 7 - Total Revenue */

SELECT
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id;


/* Query 8 - Average Order Value */

SELECT
    ROUND(
        SUM(od.quantity * p.price)
        / COUNT(DISTINCT od.order_id),
        2
    ) AS average_order_value
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id;


/* ============================================================
   SECTION 3 - DAILY SALES ANALYSIS
   ============================================================ */


/* Query 9 - Revenue by Date */

SELECT
    o.date,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY o.date
ORDER BY o.date;


/* Query 10 - Orders by Date */

SELECT
    o.date,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY o.date
ORDER BY o.date;


/* Query 11 - Quantity Sold by Date */

SELECT
    o.date,
    SUM(od.quantity) AS pizzas_sold
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY o.date
ORDER BY o.date;


/* ============================================================
   SECTION 4 - CATEGORY ANALYSIS
   ============================================================ */


/* Query 12 - Revenue by Category */

SELECT
    pt.category,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue DESC;


/* Query 13 - Quantity Sold by Category */

SELECT
    pt.category,
    SUM(od.quantity) AS quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY quantity_sold DESC;


/* Query 14 - Orders by Category */

SELECT
    pt.category,
    COUNT(DISTINCT od.order_id) AS total_orders
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_orders DESC;


/* ============================================================
   SECTION 5 - PIZZA SIZE ANALYSIS
   ============================================================ */


/* Query 15 - Revenue by Pizza Size */

SELECT
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY revenue DESC;


/* Query 16 - Quantity Sold by Pizza Size */

SELECT
    p.size,
    SUM(od.quantity) AS quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY quantity_sold DESC;


/* Query 17 - Orders by Pizza Size */

SELECT
    p.size,
    COUNT(DISTINCT od.order_id) AS total_orders
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total_orders DESC;


/* ============================================================
   SECTION 6 - PIZZA PRODUCT ANALYSIS
   ============================================================ */


/* Query 18 - Revenue by Pizza */

SELECT
    pt.name AS pizza_name,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue DESC;


/* Query 19 - Quantity Sold by Pizza */

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY quantity_sold DESC;


/* Query 20 - Top 5 Best-Selling Pizzas */

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY quantity_sold DESC
LIMIT 5;


/* Query 21 - Bottom 5 Best-Selling Pizzas */

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY quantity_sold ASC
LIMIT 5;


/* Query 22 - Top 5 Pizzas by Revenue */

SELECT
    pt.name AS pizza_name,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue DESC
LIMIT 5;


/* Query 23 - Bottom 5 Pizzas by Revenue */

SELECT
    pt.name AS pizza_name,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue ASC
LIMIT 5;


/* ============================================================
   SECTION 7 - TIME ANALYSIS
   ============================================================ */


/* Query 24 - Orders by Hour */

SELECT
    HOUR(o.time) AS hour,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY HOUR(o.time)
ORDER BY hour;


/* Query 25 - Revenue by Hour */

SELECT
    HOUR(o.time) AS hour,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY HOUR(o.time)
ORDER BY hour;


/* Query 26 - Orders by Day of Week */

SELECT
    DAYNAME(o.date) AS day_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY DAYNAME(o.date)
ORDER BY total_orders DESC;


/* Query 27 - Orders by Day of Week
   Monday → Sunday order
*/

SELECT
    DAYNAME(o.date) AS day_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY
    DAYOFWEEK(o.date),
    DAYNAME(o.date)
ORDER BY DAYOFWEEK(o.date);


/* ============================================================
   SECTION 8 - MONTHLY ANALYSIS
   ============================================================ */


/* Query 28 - Orders by Month */

SELECT
    MONTH(o.date) AS month_number,
    MONTHNAME(o.date) AS month_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY
    MONTH(o.date),
    MONTHNAME(o.date)
ORDER BY month_number;


/* Query 29 - Revenue by Month */

SELECT
    MONTH(o.date) AS month_number,
    MONTHNAME(o.date) AS month_name,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY
    MONTH(o.date),
    MONTHNAME(o.date)
ORDER BY month_number;


/* Query 30 - Quantity Sold by Month */

SELECT
    MONTH(o.date) AS month_number,
    MONTHNAME(o.date) AS month_name,
    SUM(od.quantity) AS quantity_sold
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY
    MONTH(o.date),
    MONTHNAME(o.date)
ORDER BY month_number;


/* ============================================================
   SECTION 9 - BUSINESS QUESTIONS
   ============================================================ */


/* Query 31 - Highest Revenue-Generating Category */

SELECT
    pt.category,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue DESC
LIMIT 1;


/* Query 32 - Best-Selling Pizza */

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY quantity_sold DESC
LIMIT 1;


/* Query 33 - Highest Revenue Pizza */

SELECT
    pt.name AS pizza_name,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue DESC
LIMIT 1;


/* Query 34 - Peak Ordering Hour */

SELECT
    HOUR(o.time) AS hour,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY HOUR(o.time)
ORDER BY total_orders DESC
LIMIT 1;


/* Query 35 - Busiest Day of the Week */

SELECT
    DAYNAME(o.date) AS day_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
GROUP BY DAYOFWEEK(o.date), DAYNAME(o.date)
ORDER BY total_orders DESC
LIMIT 1;


/* ============================================================
   SECTION 10 - ADVANCED BUSINESS ANALYSIS
   ============================================================ */


/* Query 36 - Revenue Contribution by Category */

SELECT
    pt.category,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue,
    ROUND(
        SUM(od.quantity * p.price) /
        (
            SELECT SUM(od2.quantity * p2.price)
            FROM order_details od2
            JOIN pizzas p2
                ON od2.pizza_id = p2.pizza_id
        ) * 100,
        2
    ) AS revenue_percentage
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue DESC;


/* Query 37 - Revenue Contribution by Pizza Size */

SELECT
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue,
    ROUND(
        SUM(od.quantity * p.price) /
        (
            SELECT SUM(od2.quantity * p2.price)
            FROM order_details od2
            JOIN pizzas p2
                ON od2.pizza_id = p2.pizza_id
        ) * 100,
        2
    ) AS revenue_percentage
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY revenue DESC;


/* Query 38 - Average Pizza Price by Category */

SELECT
    pt.category,
    ROUND(AVG(p.price), 2) AS average_price
FROM pizzas p
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY average_price DESC;


/* Query 39 - Total Revenue, Orders and Quantity in One Result */

SELECT
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue,
    COUNT(DISTINCT od.order_id) AS total_orders,
    SUM(od.quantity) AS total_quantity,
    ROUND(
        SUM(od.quantity * p.price)
        / COUNT(DISTINCT od.order_id),
        2
    ) AS average_order_value
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id;


/* ============================================================
   SECTION 11 - TOP 10 PRODUCTS FOR POWER BI
   ============================================================ */


/* Query 40 - Top 10 Pizzas with Revenue and Quantity */

SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS quantity_sold,
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue DESC
LIMIT 10;


/* ============================================================
   SECTION 12 - FINAL DATA QUALITY CHECK
   ============================================================ */


/* Check for order_details with missing orders */

SELECT
    od.order_id
FROM order_details od
LEFT JOIN orders o
    ON od.order_id = o.order_id
WHERE o.order_id IS NULL;


/* Check for order_details with missing pizzas */

SELECT
    od.pizza_id
FROM order_details od
LEFT JOIN pizzas p
    ON od.pizza_id = p.pizza_id
WHERE p.pizza_id IS NULL;


/* Check for pizzas with missing pizza types */

SELECT
    p.pizza_type_id
FROM pizzas p
LEFT JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
WHERE pt.pizza_type_id IS NULL;


/* ============================================================
   END OF PHASE 3
   ============================================================ */