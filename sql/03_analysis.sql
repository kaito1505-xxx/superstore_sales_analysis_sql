/*
Purpose:
Exploratory analysis of sales, profit, discounts,
customers, products and regions.
*/

-- =====================================================
-- DATA VALIDATION
-- =====================================================

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT
    COUNT(*) AS total_rows,
    COUNT(order_id) AS order_id,
    COUNT(customer_id) AS customer_id,
    COUNT(product_id) AS product_id,
    COUNT(sales) AS sales,
    COUNT(profit) AS profit
FROM orders;

SELECT *
FROM orders
LIMIT 10;

-- =====================================================
-- SALES OVERVIEW
-- =====================================================

SELECT
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM orders;

-- =====================================================
-- NET PROFIT MARGIN
-- =====================================================

SELECT
    ROUND(
        SUM(profit) / SUM(sales) * 100,
        2
    ) AS profit_margin_percent
FROM orders; 

-- =====================================================
-- SALES BY CATEGORY
-- =====================================================

SELECT
    category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY category
ORDER BY total_sales DESC; 

-- =====================================================
-- PROFIT BY CATEGORY
-- =====================================================

SELECT
    category,
    SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC; 

-- =====================================================
-- AVERAGE PROFIT BY CATEGORY
-- =====================================================

SELECT
    category,
    ROUND(AVG(profit),2) AS average_profit
FROM orders
GROUP BY category
ORDER BY average_profit DESC; 

-- =====================================================
-- NUMBER OF ORDERS BY CATEGORY
-- =====================================================

SELECT 
	category,
	COUNT(*) AS number_orders
FROM orders
GROUP BY category
ORDER BY number_orders DESC; 

-- =====================================================
-- TOP 10 CUSTOMERS BY PROFIT
-- =====================================================

SELECT
    customer_name,
    SUM(profit) AS total_profit
FROM orders
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;

-- =====================================================
-- RELATIONSHIP BETWEEN CATEGORY AND PROFIT 
-- FOR THE MOST PROFITABLE CUSTOMERS
-- =====================================================

SELECT
    customer_name,
    category,
    SUM(profit) AS total_profit,
	COUNT(*) AS number_orders
FROM orders
WHERE customer_name IN (
    'Tamara Chand',
    'Keith Dawkins',
    'Sanjit Chand'
)
GROUP BY customer_name, category
ORDER BY customer_name, total_profit DESC;

-- =====================================================
-- TOP 15 PRODUCTS BY PROFIT
-- =====================================================

SELECT
    product_name,
    category,
    SUM(profit) AS total_profit,
    COUNT(*) AS orders
FROM orders
GROUP BY product_name, category
ORDER BY total_profit DESC
LIMIT 15; 

-- =====================================================
-- TOP 15 PRODUCTS BY LOSS
-- =====================================================

SELECT
    product_name,
    category,
    SUM(profit) AS total_profit,
    COUNT(*) AS orders
FROM orders
GROUP BY product_name, category
HAVING SUM(profit) < 0
ORDER BY total_profit
LIMIT 15; 

-- =====================================================
-- TOP 10 STATES BY PROFIT
-- =====================================================

SELECT
    state,	
    SUM(profit) AS total_profit
FROM orders
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;

-- =====================================================
-- TOP 10 STATES BY LOSS
-- =====================================================

SELECT
    state,
    SUM(profit) AS total_profit
FROM orders
GROUP BY state
ORDER BY total_profit ASC
LIMIT 10;

-- =====================================================
-- SALES AND PROFIT BY SEGMENT
-- =====================================================

SELECT
    segment,
    SUM(profit) AS total_profit,
    SUM(sales) AS total_sales
FROM orders
GROUP BY segment
ORDER BY total_profit DESC;  

-- =====================================================
-- PROFIT BY CATEGORY AND DISCOUNT
-- =====================================================

SELECT 
	category, 
	CONCAT(ROUND(discount*100, 0), '%') AS discounts, 
	SUM(profit) AS total_profit
FROM orders
WHERE discount>0
GROUP BY category, discounts
ORDER BY total_profit DESC


-- =====================================================
-- PROFIT, SALES AND NUMBER OF ORDERS BY DISCOUNT
-- =====================================================

SELECT
	discount,
	SUM(profit) AS total_profit,
	SUM(sales) AS total_sales,
	COUNT(*) AS orders
FROM orders
GROUP BY discount
ORDER BY discount;

-- =====================================================
-- PROFIT BY CATEGORY AND SUBCATEGORY
-- =====================================================

SELECT
	category,
	sub_category,
	SUM(profit) AS total_profit,
	COUNT(*) AS orders
FROM orders
GROUP BY category, sub_category
ORDER BY total_profit DESC;

-- =====================================================
-- SALES AND PROFIT BY SUBCATEGORY
-- =====================================================

SELECT
    sub_category,
    COUNT(*) AS orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM orders
GROUP BY sub_category
ORDER BY total_sales DESC;