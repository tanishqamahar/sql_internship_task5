-- queries.sql : Example JOIN queries and tasks

USE ecommerce_db;

-- 1) INNER JOIN: orders with customer info (only matched rows)
SELECT o.order_id, o.order_date, c.first_name, c.last_name, o.total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- 2) LEFT JOIN: all customers and their orders (if any)
SELECT c.customer_id, c.first_name, c.last_name, o.order_id, o.total
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 3) RIGHT JOIN: all orders and their customers (if any). Note: RIGHT JOIN less common.
SELECT o.order_id, o.order_date, c.customer_id, c.first_name
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id;

-- 4) FULL OUTER JOIN emulation in MySQL (use UNION of LEFT and RIGHT excluding duplicates)
SELECT c.customer_id, c.first_name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id, c.first_name, o.order_id
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id;

-- 5) JOIN across 3 tables (orders -> order_items -> products)
SELECT o.order_id, c.first_name, p.name AS product_name, oi.quantity, oi.price
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id;

-- 6) Self-join example (find customers with same city as another customer)
SELECT a.customer_id AS id1, a.first_name AS name1, b.customer_id AS id2, b.first_name AS name2, a.city
FROM customers a
JOIN customers b ON a.city = b.city AND a.customer_id <> b.customer_id;

-- 7) Nested joins + aggregation: top-selling products by quantity
SELECT p.product_id, p.name, SUM(oi.quantity) AS total_qty_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_qty_sold DESC;

-- 8) Cartesian product (cross join) example (use with caution)
SELECT c.first_name, p.name
FROM customers c
CROSS JOIN products p
LIMIT 10;

-- 9) Example of joining without explicit foreign key (works if columns match)
-- (Create two tables with matching values; here we use existing customer_id)
SELECT c.first_name, o.order_id
FROM customers c, orders o
WHERE c.customer_id = o.customer_id;

-- 10) How to optimize joins: add indexes (example)
-- CREATE INDEX idx_orders_customer ON orders(customer_id);
-- CREATE INDEX idx_orderitems_product ON order_items(product_id);
