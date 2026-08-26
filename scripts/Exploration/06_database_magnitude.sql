--Total Customers By Country
SELECT country,COUNT(Distinct customer_key) AS customers_count
FROM gold.dim_customers
GROUP BY country    
ORDER BY customers_count DESC;

--Total customers By Gender
SELECT gender,COUNT(DISTINCT customer_key) AS customers_count
FROM gold.dim_customers
GROUP BY gender
Order by customers_count Desc;

--Total products by category
SELECT category,COUNT(Distinct product_key) AS products_count
FROM gold.dim_products
GROUP BY category
ORDER BY products_count DESC;

--Average costs in each category
SELECT category,AVG(cost) AS average_cost
FROM gold.dim_products
GROUP BY category   
ORDER BY average_cost DESC;

--Total revenue generated for each category?
SELECT p.category,SUM(s.quantity*s.price) AS total_revenue
FROM gold.dim_products p RIGHT JOIN gold.fact_sales s ON p.product_key = s.product_key
GROUP BY category   
ORDER BY total_revenue DESC;

--Total revenue generated for by each customer?
SELECT c.customer_key,c.first_name,SUM(s.quantity*s.price) AS total_revenue
FROM gold.dim_customers c RIGHT JOIN gold.fact_sales s ON c.customer_key = s.customer_key
GROUP BY c.customer_key,c.first_name
ORDER BY total_revenue DESC;

--distribution of sales by country
SELECT c.country,SUM(s.quantity*s.price) AS total_revenue
FROM gold.dim_customers c RIGHT JOIN gold.fact_sales s ON c.customer_key = s.customer_key
GROUP BY c.country
ORDER BY total_revenue DESC;