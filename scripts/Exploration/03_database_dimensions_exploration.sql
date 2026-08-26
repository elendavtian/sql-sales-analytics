--All countries our customers are from
SELECT DISTINCT country 
FROM gold.dim_customers;

-- All categories of products we sell
SELECT DISTINCT category
FROM gold.dim_products;

--Products we sell by category and sub-category
SELECT DISTINCT category, subcategory, product_name
FROM gold.dim_products
ORDER BY 1,2,3;

