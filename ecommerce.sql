
CREATE TABLE ecommerce (
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    state VARCHAR(150),
    country VARCHAR(100),
    market VARCHAR(50),
    region VARCHAR(100),
    product_id VARCHAR(50),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name TEXT,
    sales NUMERIC(15,4),
    quantity INTEGER,
    discount NUMERIC(10,4),
    profit NUMERIC(15,4),
    shipping_cost NUMERIC(15,4),
    order_priority VARCHAR(50),
    year INTEGER
);


SELECT COUNT(*) AS total_rows
FROM public.ecommerce;


SELECT *
FROM public.ecommerce
LIMIT 10;

-----------------------------------------------------------------

-- Query 1: Top 10 Profitable Products
SELECT product_name, ROUND(SUM(profit), 2) AS total_profit
FROM public.ecommerce
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- Query 2: Top 10 Customers by Sales
SELECT customer_name, ROUND(SUM(sales), 2) AS total_sales
FROM public.ecommerce
WHERE customer_name IS NOT NULL
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Query 3: Region-wise Total Sales
SELECT region, ROUND(SUM(sales), 2) AS total_sales
FROM public.ecommerce
GROUP BY region
ORDER BY total_sales DESC;

-- Query 4: Category-wise Average Profit
SELECT category, ROUND(AVG(profit), 2) AS average_profit
FROM public.ecommerce
GROUP BY category
ORDER BY average_profit DESC;


-- Query 5: Highest Discount Category
SELECT category, ROUND(AVG(discount)*100,2) AS average_discount_percentage
FROM public.ecommerce
GROUP BY category
ORDER BY average_discount_percentage DESC;

-- Query 6: Orders with Negative Profit
SELECT order_id, order_date, customer_name, product_name, category, sales, profit
FROM public.ecommerce
WHERE profit < 0
ORDER BY profit ASC;

SELECT COUNT(*) AS total_loss_transactions, ROUND(SUM(profit),2) AS total_negative_profit
FROM public.ecommerce
WHERE profit < 0;

-- Query 7: Monthly Sales Trend
SELECT DATE_TRUNC('month', order_date)::DATE AS sales_month, ROUND(SUM(sales),2) AS total_sales
FROM public.ecommerce
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month ASC;

-- Query 8: Market-wise Revenue Analysis
SELECT market, ROUND(SUM(sales),2) AS total_revenue
FROM public.ecommerce
GROUP BY market
ORDER BY total_revenue DESC;

-- Query 9: Top-performing Sub-categories
SELECT sub_category, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit
FROM public.ecommerce
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- Query 10: Ship Mode Usage Analysis
SELECT ship_mode, COUNT(DISTINCT order_id) AS total_orders,
ROUND(
	COUNT(DISTINCT order_id)*100.0/SUM(COUNT(DISTINCT order_id)) OVER(), 2
) AS usage_percentage
FROM public.ecommerce
GROUP BY ship_mode
ORDER BY total_orders DESC;

-- Total Profit by Category
SELECT category, ROUND(SUM(profit),2) AS total_profit
FROM public.ecommerce
GROUP BY category
ORDER BY total_profit ASC;