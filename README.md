# SQL Sales Analytics

## 📌 Project Overview

This project performs exploratory data analysis on sales data using
Microsoft SQL Server and T-SQL.

The main objective is to explore the database, understand the structure
and characteristics of the data, and answer business-related questions
about customers, products, and sales.

The project follows an exploratory approach, starting with database
and dimension exploration and progressing toward measures, magnitude
analysis, and ranking analysis.

---

## 🎯 Project Objectives

The analysis aims to answer questions such as:

- What is the structure of the sales database?
- What countries do customers come from?
- What are the different product categories and subcategories?
- What is the time range covered by the sales data?
- What are the overall sales and quantity metrics?
- Which countries and categories have the largest customer or product
  populations?
- Which products generate the most revenue?
- Which customers generate the most revenue?
- Which products and customers rank highest and lowest according to
  different business measures?

---

## 🗂️ Dataset

The project uses three CSV files representing customers, products,
and sales transactions.

## 🏗️ Data Model

The database uses a simple star-schema structure.

The `fact_sales` table contains sales transactions and connects to
the customer and product dimension tables.

```text
                 ┌─────────────────────┐
                 │   dim_customers     │
                 │                     │
                 │ customer_key        │
                 │ customer_id         │
                 │ country             │
                 │ gender              │
                 │ birthdate           │
                 └──────────┬──────────┘
                            │
                       customer_key
                            │
                            ▼
                 ┌─────────────────────┐
                 │     fact_sales      │
                 │                     │
                 │ order_number        │
                 │ product_key         │
                 │ customer_key        │
                 │ order_date          │
                 │ sales_amount        │
                 │ quantity            │
                 │ price               │
                 └──────────┬──────────┘
                            │
                        product_key
                            │
                            ▼
                 ┌─────────────────────┐
                 │    dim_products     │
                 │                     │
                 │ product_key         │
                 │ product_id          │
                 │ product_name        │
                 │ category            │
                 │ subcategory         │
                 │ cost                │
                 └─────────────────────┘