--The date of first and last order
SELECT MIN(order_date) AS first_order,
MAX(order_date) AS last_order 
FROM gold.fact_sales;

--How many years of sales are available
SELECT MIN(order_date) AS first_order,
MAX(order_date) AS last_order ,
DATEDIFF(year,MIN(order_date),MAX(order_date)) AS years_of_sales
FROM gold.fact_sales;

--Find the youngest and oldest customer

SELECT MIN(birthdate) AS oldest_birthdate,
DATEDIFF(year,Min(birthdate),GETDATE()) AS oldest_age,
MAX (birthdate) AS youngest_birthdate,
DATEDIFF(year,MAX(birthdate),GETDATE()) AS youngest_age
FROM gold.dim_customers;