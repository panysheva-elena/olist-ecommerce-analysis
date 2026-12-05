# olist-ecommerce-analysis
SQL analysis of customer behavior and order cancellations using the Olist e-commerce dataset
## Project Overview

The goal of this project is to analyze customer purchasing behavior and order patterns on the Olist e-commerce marketplace to identify potential opportunities for improving business operations and customer experience.

## Dataset & Tools

**Dataset:** Brazilian E-Commerce Public Dataset by Olist (Kaggle).

The dataset contains information about orders placed on the Brazilian Olist marketplace, including customers, products, payments, reviews, sellers, and deliveries.

The original dataset consists of nine CSV files, which were imported into a PostgreSQL database for analysis.

**Tools:**
- **PostgreSQL** — data storage and SQL analysis.
- **DBeaver** — SQL query development and database exploration.
- **Notion** — documentation of analytical findings and business insights.
- **GitHub** — SQL code storage and project portfolio.

**Data source:** https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Analysis & Key Findings

### 1. Repeat Customer Rate

Only **3.12%** of unique customers placed more than one recorded order. This metric includes all order statuses and does not account for different observation periods.

**SQL:** [01_repeat_customer_rate.sql](sql/01_repeat_customer_rate.sql)

### 2. Order Status Distribution

The dataset contains eight order statuses. Most orders were marked as `delivered` (96,478 out of 99,441 orders).

**SQL:** [02_order_status_distribution.sql](sql/02_order_status_distribution.sql)

### 3. Order Cancellation Analysis

- First orders: **564 cancellations out of 96,096 orders (0.59%)**.
- Repeat orders: **61 cancellations out of 3,345 orders (1.82%)**.

The cancellation rate among repeat orders was approximately three times higher than among first orders. The dataset does not identify who initiated the cancellations or why they occurred.

**SQL:** [03_order_cancellation_analysis.sql](sql/03_order_cancellation_analysis.sql)
### 4. Payment Approval Data Quality

Identified **14 delivered orders** without recorded payment approval dates. All 14 have associated boleto payment records and were placed in January–February 2017.

Among 559 delivered boleto orders placed during these two months, the missing approval rate was **2.50%**.

The underlying cause remains unknown. The investigation highlights the importance of validating data completeness and consistency across related tables.

**SQL:** [05_payment_approval_data_quality.sql](sql/05_payment_approval_data_quality.sql)

## Project Status

**In progress.** Further analysis will explore order lifecycle patterns, customer behavior, and data quality.
