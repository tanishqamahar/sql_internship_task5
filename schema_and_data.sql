-- ecommerce_db schema + sample data
-- Save this file as schema_and_data.sql and import into MySQL (Workbench or CLI)
DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- customers
CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  city VARCHAR(50),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- products
CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  category VARCHAR(50),
  price DECIMAL(10,2) NOT NULL,
  stock INT DEFAULT 0
);

-- orders
CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  status VARCHAR(30) DEFAULT 'placed',
  total DECIMAL(10,2) DEFAULT 0,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- order items (many-to-one with orders)
CREATE TABLE order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert sample customers
INSERT INTO customers (first_name, last_name, email, city) VALUES
('Asha','Verma','asha.verma@example.com','Delhi'),
('Rahul','Kumar','rahul.kumar@example.com','Noida'),
('Priya','Sharma','priya.sharma@example.com','Gurgaon'),
('Vikram','Singh','vikram.singh@example.com','Faridabad');

-- Insert sample products
INSERT INTO products (name, category, price, stock) VALUES
('Wireless Mouse','Accessories',599.00,50),
('Mechanical Keyboard','Accessories',2499.00,20),
('27-inch Monitor','Electronics',13999.00,8),
('USB-C Charger','Electronics',799.00,100),
('Gaming Chair','Furniture',8999.00,5);

-- Insert sample orders
INSERT INTO orders (customer_id, order_date, status, total) VALUES
(1, '2025-10-01', 'delivered', 3198.00),
(2, '2025-10-03', 'shipped', 14998.00),
(1, '2025-10-10', 'placed', 799.00),
(3, '2025-10-11', 'cancelled', 2499.00);

-- Insert sample order_items
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 599.00),
(1, 4, 1, 799.00),
(2, 3, 1, 13999.00),
(2, 2, 1, 2499.00),
(3, 4, 1, 799.00),
(4, 2, 1, 2499.00);

-- Update order totals (simple recalculation)
UPDATE orders o
JOIN (
  SELECT oi.order_id, SUM(oi.quantity * oi.price) AS calc_total
  FROM order_items oi
  GROUP BY oi.order_id
) t ON o.order_id = t.order_id
SET o.total = t.calc_total;
