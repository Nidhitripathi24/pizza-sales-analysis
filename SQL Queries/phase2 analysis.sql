/* ============================================================
   PIZZA SALES ANALYSIS
   PHASE 2 - DATABASE SETUP & DATA VALIDATION
   Database: MySQL
   ============================================================ */


/* ============================================================
   1. CREATE DATABASE
   ============================================================ */

CREATE DATABASE IF NOT EXISTS pizza_sales;

USE pizza_sales;


/* ============================================================
   2. CHECK TABLES
   ============================================================ */

SHOW TABLES;


/* ============================================================
   3. CHECK TABLE STRUCTURES
   ============================================================ */

DESCRIBE orders;

DESCRIBE order_details;

DESCRIBE pizzas;

DESCRIBE pizza_types;


/* ============================================================
   4. CHECK ROW COUNTS
   ============================================================ */

SELECT 'orders' AS table_name, COUNT(*) AS row_count
FROM orders;

SELECT 'order_details' AS table_name, COUNT(*) AS row_count
FROM order_details;

SELECT 'pizzas' AS table_name, COUNT(*) AS row_count
FROM pizzas;

SELECT 'pizza_types' AS table_name, COUNT(*) AS row_count
FROM pizza_types;


/* ============================================================
   5. PREVIEW DATA
   ============================================================ */

SELECT *
FROM orders
LIMIT 10;

SELECT *
FROM order_details
LIMIT 10;

SELECT *
FROM pizzas
LIMIT 10;

SELECT *
FROM pizza_types
LIMIT 10;


/* ============================================================
   6. CHECK FOR NULL VALUES
   ============================================================ */


/* Orders */

SELECT *
FROM orders
WHERE order_id IS NULL
   OR date IS NULL
   OR time IS NULL;


/* Order Details */

SELECT *
FROM order_details
WHERE order_details_id IS NULL
   OR order_id IS NULL
   OR pizza_id IS NULL
   OR quantity IS NULL;


/* Pizzas */

SELECT *
FROM pizzas
WHERE pizza_id IS NULL
   OR pizza_type_id IS NULL
   OR size IS NULL
   OR price IS NULL;


/* Pizza Types */

SELECT *
FROM pizza_types
WHERE pizza_type_id IS NULL
   OR name IS NULL
   OR category IS NULL;


/* ============================================================
   7. CHECK FOR DUPLICATE PRIMARY KEY VALUES
   ============================================================ */


/* Orders */

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;


/* Order Details */

SELECT
    order_details_id,
    COUNT(*) AS duplicate_count
FROM order_details
GROUP BY order_details_id
HAVING COUNT(*) > 1;


/* Pizzas */

SELECT
    pizza_id,
    COUNT(*) AS duplicate_count
FROM pizzas
GROUP BY pizza_id
HAVING COUNT(*) > 1;


/* Pizza Types */

SELECT
    pizza_type_id,
    COUNT(*) AS duplicate_count
FROM pizza_types
GROUP BY pizza_type_id
HAVING COUNT(*) > 1;


/* ============================================================
   8. FIX DATA TYPES
   ============================================================

   The MySQL CSV import wizard may import string columns
   as TEXT. We convert ID columns to VARCHAR so they can
   properly participate in primary/foreign keys.
   ============================================================ */


/* Orders */

ALTER TABLE orders
MODIFY COLUMN order_id INT NOT NULL;


/* Order Details */

ALTER TABLE order_details
MODIFY COLUMN order_details_id INT NOT NULL;

ALTER TABLE order_details
MODIFY COLUMN order_id INT NOT NULL;

ALTER TABLE order_details
MODIFY COLUMN pizza_id VARCHAR(50) NOT NULL;

ALTER TABLE order_details
MODIFY COLUMN quantity INT NOT NULL;


/* Pizzas */

ALTER TABLE pizzas
MODIFY COLUMN pizza_id VARCHAR(50) NOT NULL;

ALTER TABLE pizzas
MODIFY COLUMN pizza_type_id VARCHAR(50) NOT NULL;

ALTER TABLE pizzas
MODIFY COLUMN size VARCHAR(10) NOT NULL;

ALTER TABLE pizzas
MODIFY COLUMN price DECIMAL(10,2) NOT NULL;


/* Pizza Types */

ALTER TABLE pizza_types
MODIFY COLUMN pizza_type_id VARCHAR(50) NOT NULL;

ALTER TABLE pizza_types
MODIFY COLUMN name VARCHAR(100) NOT NULL;

ALTER TABLE pizza_types
MODIFY COLUMN category VARCHAR(50) NOT NULL;


/* ============================================================
   9. ADD PRIMARY KEYS
   ============================================================ */


/* Orders */

ALTER TABLE orders
ADD PRIMARY KEY (order_id);


/* Order Details */

ALTER TABLE order_details
ADD PRIMARY KEY (order_details_id);


/* Pizzas */

ALTER TABLE pizzas
ADD PRIMARY KEY (pizza_id);


/* Pizza Types */

ALTER TABLE pizza_types
ADD PRIMARY KEY (pizza_type_id);


/* ============================================================
   10. VALIDATE RELATIONSHIP DATA
   ============================================================ */


/* Check that every order_id in order_details
   exists in orders */

SELECT
    od.order_id
FROM order_details od
LEFT JOIN orders o
    ON od.order_id = o.order_id
WHERE o.order_id IS NULL;


/* Check that every pizza_id in order_details
   exists in pizzas */

SELECT
    od.pizza_id
FROM order_details od
LEFT JOIN pizzas p
    ON od.pizza_id = p.pizza_id
WHERE p.pizza_id IS NULL;


/* Check that every pizza_type_id in pizzas
   exists in pizza_types */

SELECT
    p.pizza_type_id
FROM pizzas p
LEFT JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
WHERE pt.pizza_type_id IS NULL;


/* ============================================================
   11. ADD FOREIGN KEYS
   ============================================================ */


/* orders → order_details */

ALTER TABLE order_details
ADD CONSTRAINT fk_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);


/* pizzas → order_details */

ALTER TABLE order_details
ADD CONSTRAINT fk_pizza
FOREIGN KEY (pizza_id)
REFERENCES pizzas(pizza_id);


/* pizza_types → pizzas */

ALTER TABLE pizzas
ADD CONSTRAINT fk_pizza_type
FOREIGN KEY (pizza_type_id)
REFERENCES pizza_types(pizza_type_id);


/* ============================================================
   12. VERIFY PRIMARY KEYS
   ============================================================ */

SHOW INDEX FROM orders;

SHOW INDEX FROM order_details;

SHOW INDEX FROM pizzas;

SHOW INDEX FROM pizza_types;


/* ============================================================
   13. VERIFY FOREIGN KEYS
   ============================================================ */

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'pizza_sales'
AND REFERENCED_TABLE_NAME IS NOT NULL;


/* ============================================================
   14. FINAL TABLE STRUCTURES
   ============================================================ */

DESCRIBE orders;

DESCRIBE order_details;

DESCRIBE pizzas;

DESCRIBE pizza_types;


/* ============================================================
   15. FINAL ROW COUNTS
   ============================================================ */

SELECT
    'orders' AS table_name,
    COUNT(*) AS total_rows
FROM orders

UNION ALL

SELECT
    'order_details',
    COUNT(*)
FROM order_details

UNION ALL

SELECT
    'pizzas',
    COUNT(*)
FROM pizzas

UNION ALL

SELECT
    'pizza_types',
    COUNT(*)
FROM pizza_types;


/* ============================================================
   16. FINAL DATA PREVIEW
   ============================================================ */

SELECT *
FROM orders
LIMIT 5;

SELECT *
FROM order_details
LIMIT 5;

SELECT *
FROM pizzas
LIMIT 5;

SELECT *
FROM pizza_types
LIMIT 5;


/* ============================================================
   PHASE 2 COMPLETE
   ============================================================ */