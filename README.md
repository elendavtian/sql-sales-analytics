# SQL Sales Analytics

## 📌 Project Overview

This project performs exploratory and advanced data analysis on sales
data using Microsoft SQL Server and T-SQL.

The main objective is to explore the database, understand the structure
and characteristics of the data, analyze sales performance, identify
customer and product patterns, and generate business-oriented insights.

The project follows a structured analytics approach, starting with
database and dimension exploration and progressing toward measures,
magnitude analysis, ranking analysis, and advanced analytics.

The project is divided into two main analytical stages:

1. **Exploratory Data Analysis (EDA)**
2. **Advanced Analytics**

---

## 🎯 Project Objectives

The analysis aims to answer business questions such as:

### Exploratory Analysis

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

### Advanced Analytics

- How do sales change over time?
- What are the monthly and yearly sales trends?
- What is the cumulative sales performance over time?
- How is each product performing compared with its average sales?
- How does current product performance compare with previous-year
  performance?
- How can customers be segmented based on their purchasing behavior?
- How can products be segmented based on their sales performance?
- What are the key performance indicators for customers and products?
- Which customers and products are the most valuable?
- How can analytical results be consolidated into reusable reporting
  views?

---

## 🗂️ Dataset

The project uses three CSV files representing customers, products,
and sales transactions.

The dataset contains information about:

- Customers
- Products
- Sales transactions

---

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