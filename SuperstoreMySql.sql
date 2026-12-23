 USE superstore_db;

-- Create regions table
CREATE TABLE IF NOT EXISTS regions (
    region_name   VARCHAR(20),
    region_head   VARCHAR(30),
    target_sales  DECIMAL(10,2)
);

INSERT INTO regions VALUES
('West',    'John Smith',  700000.00),
('East',    'Sara Lee',    650000.00),
('Central', 'Raj Patel',   500000.00),
('South',   'Amy Wilson',  400000.00);

-- Create categories table
CREATE TABLE IF NOT EXISTS categories (
    category_name  VARCHAR(20),
    department     VARCHAR(30),
    target_profit  DECIMAL(10,2)
);

INSERT INTO categories VALUES
('Technology',      'Electronics Dept',  120000.00),
('Furniture',       'Home & Office Dept',  50000.00),
('Office Supplies', 'Stationery Dept',     80000.00);

-- Verify both tables created
SELECT * FROM regions;
SELECT * FROM categories;


DESCRIBE superstore;


USE superstore_db;

-- 1. Total Sales and Total Profit
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore;


-- 2. Total Number of Orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore;


-- 3. Category-wise Sales
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;


-- 4. Region-wise Profit
SELECT
    region,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;


-- 5. Top 10 Best-Selling Products
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 6. Monthly Sales Analysis
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM superstore
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;


-- 7. Top 10 Customers by Sales
SELECT
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- 8. Sub-Category-wise Profit
SELECT
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;


-- 9. Average Discount
SELECT
    ROUND(AVG(discount), 3) AS average_discount
FROM superstore;


-- 10. Top 10 States by Sales
SELECT
    state,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;
