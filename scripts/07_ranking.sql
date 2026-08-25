--which 5 products generate the most revenue?
SELECT TOP 5 p.product_key,p.product_name,SUM(s.quantity*s.price) AS revenue
FROM gold.fact_sales s LEFT JOIN gold.dim_products p ON s.product_key = p.product_key
GROUP BY p.product_key,p.product_name
ORDER BY revenue DESC;
SELECT * FROM(
    SELECT  p.product_key,p.product_name,SUM(s.quantity*s.price) AS revenue,
    ROW_NUMBER() OVER (ORDER BY SUM(s.quantity*s.price) DESC) AS revenue_rank
    FROM gold.fact_sales s LEFT JOIN gold.dim_products p ON s.product_key = p.product_key
    GROUP BY p.product_key,p.product_name) r
WHERE revenue_rank <= 5;



--What are the 5 worst-performing products in terms of sales?
SELECT TOP 5 p.product_key,p.product_name,SUM(s.quantity*s.price) AS revenue
FROM gold.fact_sales s LEFT JOIN gold.dim_products p ON s.product_key = p.product_key
GROUP BY p.product_key,p.product_name
ORDER BY revenue ASC;