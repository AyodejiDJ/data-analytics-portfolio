CREATE DATABASE ecommerce_analysis;

USE ecommerce_analysis;
SHOW DATABASES;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
USE ecommerce_analysis;

SHOW TABLES;
USE ecommerce_analysis;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);
INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Accessories'),
(3, 'Furniture'),
(4, 'Fashion'),
(5, 'Home Appliances'),
(6, 'Sports');
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    payment_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers
(customer_id, customer_name, email, city, country)
VALUES
(9, 'Peter Okafor', 'peter@gmail.com', 'Enugu', 'Nigeria'),
(10, 'Chika Eze', 'chika@gmail.com', 'Owerri', 'Nigeria'),
(11, 'Samuel Ade', 'samuel@gmail.com', 'Ibadan', 'Nigeria'),
(12, 'Linda Brown', 'linda@gmail.com', 'Manchester', 'UK'),
(13, 'Robert Green', 'robert@gmail.com', 'Birmingham', 'UK'),
(14, 'Angela White', 'angela@gmail.com', 'New York', 'USA'),
(15, 'James Miller', 'james@gmail.com', 'Chicago', 'USA'),
(16, 'Sophia Wilson', 'sophia@gmail.com', 'Ottawa', 'Canada'),
(17, 'Benjamin Hall', 'ben@gmail.com', 'Calgary', 'Canada'),
(18, 'Olivia Martin', 'olivia@gmail.com', 'Accra', 'Ghana'),
(19, 'Nathan Lewis', 'nathan@gmail.com', 'Kumasi', 'Ghana'),
(20, 'Aisha Bello', 'aisha@gmail.com', 'Kano', 'Nigeria'),
(21, 'Ibrahim Musa', 'ibrahim@gmail.com', 'Kaduna', 'Nigeria'),
(22, 'Faith Johnson', 'faith@gmail.com', 'London', 'UK'),
(23, 'Daniel Clark', 'danielc@gmail.com', 'Houston', 'USA'),
(24, 'Victoria Adams', 'victoria@gmail.com', 'Toronto', 'Canada'),
(25, 'Michael Scott', 'michael.scott@gmail.com', 'Lagos', 'Nigeria'),
(26, 'Deborah James', 'deborah@gmail.com', 'Abuja', 'Nigeria'),
(27, 'Charles King', 'charles@gmail.com', 'Port Harcourt', 'Nigeria'),
(28, 'Grace Taylor', 'grace.t@gmail.com', 'London', 'UK'),
(29, 'Joseph Young', 'joseph@gmail.com', 'Boston', 'USA'),
(30, 'Emily Harris', 'emily@gmail.com', 'Vancouver', 'Canada'),
(31, 'David Moore', 'davidm@gmail.com', 'Accra', 'Ghana'),
(32, 'Ruth Collins', 'ruth@gmail.com', 'Abeokuta', 'Nigeria'),
(33, 'Anthony Walker', 'anthony@gmail.com', 'Benin City', 'Nigeria'),
(34, 'Janet Lewis', 'janet@gmail.com', 'Liverpool', 'UK'),
(35, 'Paul Anderson', 'paul@gmail.com', 'Los Angeles', 'USA'),
(36, 'Elizabeth Thomas', 'elizabeth@gmail.com', 'Montreal', 'Canada'),
(37, 'Stephen Evans', 'stephen@gmail.com', 'Ibadan', 'Nigeria'),
(38, 'Mary Thompson', 'mary.t@gmail.com', 'Kumasi', 'Ghana');

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT *
FROM customers
ORDER BY customer_id;

INSERT INTO customers
(customer_id, customer_name, email, city, country)
VALUES
(1, 'John Smith', 'john@gmail.com', 'Lagos', 'Nigeria'),
(2, 'Mary Johnson', 'mary@gmail.com', 'Abuja', 'Nigeria'),
(3, 'David Okoro', 'david@gmail.com', 'Port Harcourt', 'Nigeria'),
(4, 'Grace Adeyemi', 'grace@gmail.com', 'Ibadan', 'Nigeria'),
(5, 'Michael Brown', 'michael@gmail.com', 'London', 'UK'),
(6, 'Sarah Wilson', 'sarah@gmail.com', 'Manchester', 'UK'),
(7, 'Daniel James', 'daniel@gmail.com', 'New York', 'USA'),
(8, 'Sophia White', 'sophia@gmail.com', 'Toronto', 'Canada');

INSERT INTO customers
(customer_id, customer_name, email, city, country)
VALUES
(39, 'Benjamin Clark', 'benjamin@gmail.com', 'Liverpool', 'UK'),
(40, 'Esther Williams', 'esther@gmail.com', 'Calabar', 'Nigeria');

INSERT INTO products
(product_id, product_name, category, price)
VALUES
(1, 'Samsung Galaxy S24', 'Electronics', 850000.00),
(2, 'iPhone 15', 'Electronics', 1200000.00),
(3, 'HP Laptop', 'Computers', 750000.00),
(4, 'Dell Laptop', 'Computers', 680000.00),
(5, 'Wireless Headphones', 'Accessories', 45000.00),
(6, 'Bluetooth Speaker', 'Electronics', 35000.00),
(7, 'Smart Watch', 'Accessories', 65000.00),
(8, 'USB Flash Drive', 'Accessories', 12000.00),
(9, 'Power Bank', 'Electronics', 25000.00),
(10, 'Samsung Tablet', 'Electronics', 320000.00),
(11, 'Office Chair', 'Furniture', 85000.00),
(12, 'Wooden Table', 'Furniture', 120000.00),
(13, 'Standing Fan', 'Home Appliances', 55000.00),
(14, 'Refrigerator', 'Home Appliances', 450000.00),
(15, 'Microwave Oven', 'Home Appliances', 180000.00),
(16, 'Electric Kettle', 'Home Appliances', 28000.00),
(17, 'Men Sneakers', 'Fashion', 45000.00),
(18, 'Women Handbag', 'Fashion', 38000.00),
(19, 'Wrist Watch', 'Fashion', 55000.00),
(20, 'Men T-Shirt', 'Fashion', 12000.00),
(21, 'Women Dress', 'Fashion', 25000.00),
(22, 'School Bag', 'Accessories', 18000.00),
(23, 'Running Shoes', 'Fashion', 60000.00),
(24, 'Digital Camera', 'Electronics', 380000.00),
(25, 'Printer', 'Computers', 150000.00),
(26, 'Computer Mouse', 'Accessories', 15000.00),
(27, 'Keyboard', 'Accessories', 22000.00),
(28, 'Monitor', 'Computers', 210000.00),
(29, 'Air Conditioner', 'Home Appliances', 650000.00),
(30, 'Washing Machine', 'Home Appliances', 520000.00),
(31, 'Blender', 'Home Appliances', 42000.00),
(32, 'Gas Cooker', 'Home Appliances', 135000.00),
(33, 'Sofa Set', 'Furniture', 480000.00),
(34, 'Bookshelf', 'Furniture', 95000.00),
(35, 'Wall Clock', 'Home Decor', 18000.00),
(36, 'Table Lamp', 'Home Decor', 22000.00),
(37, 'Sunglasses', 'Fashion', 28000.00),
(38, 'Perfume', 'Beauty', 35000.00),
(39, 'Face Cream', 'Beauty', 15000.00),
(40, 'Electric Iron', 'Home Appliances', 32000.00);

INSERT INTO orders
(order_id, customer_id, product_id, quantity, order_date)
VALUES
(1, 1, 5, 2, '2026-01-02'),
(2, 2, 1, 1, '2026-01-03'),
(3, 3, 8, 3, '2026-01-04'),
(4, 4, 12, 1, '2026-01-05'),
(5, 5, 3, 2, '2026-01-06'),
(6, 6, 7, 1, '2026-01-07'),
(7, 7, 15, 2, '2026-01-08'),
(8, 8, 20, 4, '2026-01-09'),
(9, 9, 2, 1, '2026-01-10'),
(10, 10, 10, 2, '2026-01-11'),
(11, 11, 18, 1, '2026-01-12'),
(12, 12, 6, 3, '2026-01-13'),
(13, 13, 25, 1, '2026-01-14'),
(14, 14, 14, 1, '2026-01-15'),
(15, 15, 9, 2, '2026-01-16'),
(16, 16, 22, 3, '2026-01-17'),
(17, 17, 17, 2, '2026-01-18'),
(18, 18, 30, 1, '2026-01-19'),
(19, 19, 11, 2, '2026-01-20'),
(20, 20, 4, 1, '2026-01-21'),
(21, 21, 13, 2, '2026-01-22'),
(22, 22, 19, 1, '2026-01-23'),
(23, 23, 24, 1, '2026-01-24'),
(24, 24, 16, 3, '2026-01-25'),
(25, 25, 28, 2, '2026-01-26'),
(26, 26, 21, 1, '2026-01-27'),
(27, 27, 31, 2, '2026-01-28'),
(28, 28, 26, 4, '2026-01-29'),
(29, 29, 33, 1, '2026-01-30'),
(30, 30, 35, 2, '2026-02-01'),
(31, 31, 27, 2, '2026-02-02'),
(32, 32, 38, 3, '2026-02-03'),
(33, 33, 29, 1, '2026-02-04'),
(34, 34, 36, 2, '2026-02-05'),
(35, 35, 23, 1, '2026-02-06'),
(36, 36, 32, 2, '2026-02-07'),
(37, 37, 37, 3, '2026-02-08'),
(38, 38, 34, 1, '2026-02-09'),
(39, 39, 39, 2, '2026-02-10'),
(40, 40, 40, 1, '2026-02-11');


INSERT INTO payments
(payment_id, order_id, payment_method, payment_status, payment_date)
VALUES
(1, 1, 'Card', 'Completed', '2026-01-02'),
(2, 2, 'Bank Transfer', 'Completed', '2026-01-03'),
(3, 3, 'Cash', 'Completed', '2026-01-04'),
(4, 4, 'Card', 'Pending', '2026-01-05'),
(5, 5, 'Bank Transfer', 'Completed', '2026-01-06'),
(6, 6, 'Mobile Money', 'Completed', '2026-01-07'),
(7, 7, 'Card', 'Failed', '2026-01-08'),
(8, 8, 'Cash', 'Completed', '2026-01-09'),
(9, 9, 'Bank Transfer', 'Completed', '2026-01-10'),
(10, 10, 'Card', 'Completed', '2026-01-11'),
(11, 11, 'Mobile Money', 'Pending', '2026-01-12'),
(12, 12, 'Cash', 'Completed', '2026-01-13'),
(13, 13, 'Card', 'Completed', '2026-01-14'),
(14, 14, 'Bank Transfer', 'Completed', '2026-01-15'),
(15, 15, 'Mobile Money', 'Failed', '2026-01-16'),
(16, 16, 'Card', 'Completed', '2026-01-17'),
(17, 17, 'Cash', 'Completed', '2026-01-18'),
(18, 18, 'Bank Transfer', 'Pending', '2026-01-19'),
(19, 19, 'Card', 'Completed', '2026-01-20'),
(20, 20, 'Mobile Money', 'Completed', '2026-01-21'),
(21, 21, 'Cash', 'Completed', '2026-01-22'),
(22, 22, 'Card', 'Failed', '2026-01-23'),
(23, 23, 'Bank Transfer', 'Completed', '2026-01-24'),
(24, 24, 'Mobile Money', 'Completed', '2026-01-25'),
(25, 25, 'Card', 'Completed', '2026-01-26'),
(26, 26, 'Cash', 'Pending', '2026-01-27'),
(27, 27, 'Bank Transfer', 'Completed', '2026-01-28'),
(28, 28, 'Card', 'Completed', '2026-01-29'),
(29, 29, 'Mobile Money', 'Completed', '2026-01-30'),
(30, 30, 'Cash', 'Completed', '2026-02-01'),
(31, 31, 'Card', 'Pending', '2026-02-02'),
(32, 32, 'Bank Transfer', 'Completed', '2026-02-03'),
(33, 33, 'Mobile Money', 'Completed', '2026-02-04'),
(34, 34, 'Card', 'Failed', '2026-02-05'),
(35, 35, 'Cash', 'Completed', '2026-02-06'),
(36, 36, 'Bank Transfer', 'Completed', '2026-02-07'),
(37, 37, 'Card', 'Completed', '2026-02-08'),
(38, 38, 'Mobile Money', 'Pending', '2026-02-09'),
(39, 39, 'Cash', 'Completed', '2026-02-10'),
(40, 40, 'Card', 'Completed', '2026-02-11');

USE ecommerce_analysis;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'ecommerce_analysis'
ORDER BY TABLE_NAME, ORDINAL_POSITION;

USE ecommerce_analysis;

SELECT 'customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'categories', COUNT(*)
FROM categories

UNION ALL

SELECT 'payments', COUNT(*)
FROM payments;

SELECT *
FROM customers
LIMIT 10;
SELECT *
FROM orders
LIMIT 10;

SELECT *
FROM products
LIMIT 10;

SELECT *
FROM categories
LIMIT 10;


-- checking for duplicates
SELECT
    customer_id,
    COUNT(*) AS occurrences
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    product_id,
    COUNT(*) AS occurrences
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT
    payment_id,
    COUNT(*) AS occurrences
FROM payments
GROUP BY payment_id
HAVING COUNT(*) > 1;

-- Check for missing values
SELECT
    COUNT(*) AS total_customers,
    SUM(customer_name IS NULL) AS missing_names,
    SUM(email IS NULL) AS missing_emails,
    SUM(city IS NULL) AS missing_cities,
    SUM(country IS NULL) AS missing_countries
FROM customers;

SELECT
    COUNT(*) AS total_products,
    SUM(product_name IS NULL) AS missing_product_names,
    SUM(category IS NULL) AS missing_categories,
    SUM(price IS NULL) AS missing_prices
FROM products;

SELECT
    COUNT(*) AS total_orders,
    SUM(customer_id IS NULL) AS missing_customer_ids,
    SUM(product_id IS NULL) AS missing_product_ids,
    SUM(quantity IS NULL) AS missing_quantities,
    SUM(order_date IS NULL) AS missing_order_dates
FROM orders;

SELECT
    COUNT(*) AS total_payments,
    SUM(order_id IS NULL) AS missing_order_ids,
    SUM(payment_method IS NULL) AS missing_methods,
    SUM(payment_status IS NULL) AS missing_statuses,
    SUM(payment_date IS NULL) AS missing_dates
FROM payments;

-- Check for invalid relationships
SELECT o.*
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Check products that do not exist in the products table
SELECT o.*
FROM orders o
LEFT JOIN products p
ON o.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Check for incorrect values

SELECT *
FROM products
WHERE price <= 0;

SELECT *
FROM orders
WHERE quantity <= 0;

-- Checking payment distribution

SELECT
    payment_method,
    payment_status,
    COUNT(*) AS total_payments
FROM payments
GROUP BY
    payment_method,
    payment_status
ORDER BY total_payments DESC;

-- calculating revenue from completed payments.
SELECT
    SUM(p.price * o.quantity) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    AVG(p.price * o.quantity) AS average_order_value
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Completed';

-- confirmation that each order has only one payment record.
SELECT
    order_id,
    COUNT(*) AS payment_count
FROM payments
GROUP BY order_id
HAVING COUNT(*) > 1;

-- identifying which product categories generate the most revenue.
SELECT
    p.category,
    SUM(p.price * o.quantity) AS total_revenue,
    SUM(o.quantity) AS units_sold,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Top 10 selling products
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(o.quantity) AS total_units_sold,
    SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Completed'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_units_sold DESC
LIMIT 10;

-- identifying which month generate the highest revenue
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,

    SUM(p.price * o.quantity) AS monthly_revenue,

    COUNT(DISTINCT o.order_id) AS total_orders,

    SUM(o.quantity) AS units_sold

FROM orders o

JOIN products p
    ON o.product_id = p.product_id

JOIN payments pay
    ON o.order_id = pay.order_id

WHERE pay.payment_status = 'Completed'

GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')

ORDER BY sales_month;

-- Top 10 customers by spending
SELECT
    c.customer_id,
    c.customer_name,
    c.country,

    COUNT(DISTINCT o.order_id) AS total_orders,

    SUM(o.quantity) AS total_items_purchased,

    SUM(p.price * o.quantity) AS total_spending

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN products p
    ON o.product_id = p.product_id

JOIN payments pay
    ON o.order_id = pay.order_id

WHERE pay.payment_status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name,
    c.country

ORDER BY total_spending DESC

LIMIT 10;

-- countries that contribute the most customers and revenue.
SELECT
    c.country,

    COUNT(DISTINCT c.customer_id) AS total_customers,

    COUNT(DISTINCT o.order_id) AS total_orders,

    SUM(o.quantity) AS total_items_sold,

    SUM(p.price * o.quantity) AS total_revenue

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN products p
    ON o.product_id = p.product_id

JOIN payments pay
    ON o.order_id = pay.order_id

WHERE pay.payment_status = 'Completed'

GROUP BY c.country

ORDER BY total_revenue DESC;

-- IDENTIFY REPEAT CUSTOMERS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(p.price * o.quantity) AS total_spending

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN products p
    ON o.product_id = p.product_id

JOIN payments pay
    ON o.order_id = pay.order_id

WHERE pay.payment_status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name

HAVING COUNT(DISTINCT o.order_id) > 1

ORDER BY total_orders DESC;

-- RANKING PRODUCTS BY REVENUE
WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(o.quantity) AS units_sold,
        SUM(p.price * o.quantity) AS total_revenue

    FROM orders o

    JOIN products p
        ON o.product_id = p.product_id

    JOIN payments pay
        ON o.order_id = pay.order_id

    WHERE pay.payment_status = 'Completed'

    GROUP BY
        p.product_id,
        p.product_name,
        p.category
)

SELECT
    product_id,
    product_name,
    category,
    units_sold,
    total_revenue,

    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank

FROM product_sales
ORDER BY revenue_rank;

-- classify products into performance categories.
SELECT
    p.product_name,
    p.category,
    SUM(o.quantity) AS units_sold,

    SUM(p.price * o.quantity) AS total_revenue,

    CASE
        WHEN SUM(p.price * o.quantity) >= 1000000
            THEN 'High Revenue'

        WHEN SUM(p.price * o.quantity) >= 300000
            THEN 'Medium Revenue'

        ELSE 'Low Revenue'
    END AS sales_performance

FROM orders o

JOIN products p
    ON o.product_id = p.product_id

JOIN payments pay
    ON o.order_id = pay.order_id

WHERE pay.payment_status = 'Completed'

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY total_revenue DESC;

-- showing the number of customers from each country.
SELECT
    country,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY country
ORDER BY total_customers DESC;

-- identifying which countries generate the highest revenue for the e-commerce business.
SELECT
    c.country,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.quantity) AS units_sold,
    SUM(p.price * o.quantity) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN products p
    ON o.product_id = p.product_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Completed'
GROUP BY c.country
ORDER BY total_revenue DESC;

-- Different payment methods each customer use and how succesful each method is
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN payment_status = 'Completed'
        THEN 1 ELSE 0
    END) AS successful_payments,
    SUM(CASE
        WHEN payment_status = 'Failed'
        THEN 1 ELSE 0
    END) AS failed_payments,
    SUM(CASE
        WHEN payment_status = 'Pending'
        THEN 1 ELSE 0
    END) AS pending_payments
FROM payments
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- Determining the percentage of total revenue each product contributes
WITH product_revenue AS (
    SELECT
        p.product_name,
        SUM(p.price * o.quantity) AS total_revenue
    FROM orders o
    JOIN products p
        ON o.product_id = p.product_id
    JOIN payments pay
        ON o.order_id = pay.order_id
    WHERE pay.payment_status = 'Completed'
    GROUP BY p.product_id, p.product_name
)

SELECT
    product_name,
    total_revenue,

    ROUND(
        total_revenue * 100.0 /
        SUM(total_revenue) OVER(),
        2
    ) AS revenue_percentage

FROM product_revenue
ORDER BY total_revenue DESC;

-- Classifying customers according to their total spending
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(p.price * o.quantity) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN products p
        ON o.product_id = p.product_id
    JOIN payments pay
        ON o.order_id = pay.order_id
    WHERE pay.payment_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
)

SELECT
    customer_id,
    customer_name,
    total_spending,

    CASE
        WHEN total_spending >= 1000000 THEN 'Premium Customer'
        WHEN total_spending >= 300000 THEN 'Regular Customer'
        ELSE 'Low Spending Customer'
    END AS customer_segment

FROM customer_spending
ORDER BY total_spending DESC; 

-- identifying which countries generate the highest sales revenue.
SELECT
    c.country,
    SUM(p.price * o.quantity) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.quantity) AS units_sold
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Completed'
GROUP BY c.country
ORDER BY total_revenue DESC;

-- analyse which payment methods customers use most and how much revenue each generates.
SELECT
    pay.payment_method,
    COUNT(DISTINCT pay.order_id) AS total_orders,
    SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Completed'
GROUP BY pay.payment_method
ORDER BY total_revenue DESC;

