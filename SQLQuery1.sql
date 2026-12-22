SELECT 'Total Sales' AS measure, SUM(sales_amount) AS value
FROM gold.fact_sales

UNION ALL
SELECT 'Total Quantity', SUM(quantity)
FROM gold.fact_sales

UNION ALL
SELECT 'Average Price', AVG(price)
FROM gold.fact_sales

UNION ALL
SELECT 'Total Orders', COUNT(DISTINCT order_number)
FROM gold.fact_sales

UNION ALL
SELECT 'Total Products', COUNT(distinct product_name)
FROM gold.dim_products

UNION ALL
SELECT 'Total Customers', COUNT(distinct customer_key)
FROM gold.fact_sales;
