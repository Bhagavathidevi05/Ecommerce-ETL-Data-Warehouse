# Data Dictionary – E-Commerce ETL Project

## 1. Project Overview

**Project Name:** End-to-End E-Commerce ETL Data Warehouse Using Snowflake and PySpark

**Dataset:** Olist Brazilian E-Commerce Public Dataset

**Technologies Used:** Python, PySpark, Parquet, Snowflake, SQL, and Power BI.

The purpose of this project is to extract, clean, transform, and load e-commerce data into a structured data warehouse. The processed data supports sales analysis, customer analysis, product performance analysis, and business reporting.

## 2. Dataset Description

The project uses the following source CSV files.

| No. | Dataset | Description |
|---|---|---|
| 1 | Customers | Contains customer identifiers and location information. |
| 2 | Orders | Contains order details, status, purchase timestamps, and delivery timestamps. |
| 3 | Order Items | Contains products associated with each order, including seller, price, and freight value. |
| 4 | Order Payments | Contains payment methods, payment values, and installment information. |
| 5 | Products | Contains product identifiers and product attributes. |
| 6 | Sellers | Contains seller identifiers and location information. |
| 7 | Order Reviews | Contains customer review scores and review-related information. |
| 8 | Geolocation | Contains geographic coordinates associated with Brazilian postal codes. |
| 9 | Product Category Translation | Maps Portuguese product category names to English names. |

## 3. Important Columns

### 3.1 Customers Dataset

**Source File:** `olist_customers_dataset.csv`

| Column Name | Description |
|---|---|
| customer_id | Unique identifier associated with a customer record in an order. |
| customer_unique_id | Identifier used to identify a unique customer across orders. |
| customer_zip_code_prefix | First five digits of the customer's postal code. |
| customer_city | City associated with the customer. |
| customer_state | Brazilian state associated with the customer. |

### 3.2 Orders Dataset

**Source File:** `olist_orders_dataset.csv`

| Column Name | Description |
|---|---|
| order_id | Unique identifier for an order. |
| customer_id | Identifier linking the order to the customer record. |
| order_status | Current or recorded status of the order. |
| order_purchase_timestamp | Timestamp when the order was placed. |
| order_approved_at | Timestamp when the order was approved. |
| order_delivered_carrier_date | Timestamp when the order was handed to the carrier. |
| order_delivered_customer_date | Timestamp when the order was delivered to the customer. |
| order_estimated_delivery_date | Estimated delivery date for the order. |

### 3.3 Order Items Dataset

**Source File:** `olist_order_items_dataset.csv`

| Column Name | Description |
|---|---|
| order_id | Identifier of the associated order. |
| order_item_id | Sequential item number within an order. |
| product_id | Identifier of the purchased product. |
| seller_id | Identifier of the seller fulfilling the item. |
| shipping_limit_date | Deadline for the seller to hand the item to the carrier. |
| price | Price of the product item. |
| freight_value | Freight charge associated with the item. |

### 3.4 Order Payments Dataset

**Source File:** `olist_order_payments_dataset.csv`

| Column Name | Description |
|---|---|
| order_id | Identifier of the associated order. |
| payment_sequential | Sequence number of the payment for an order. |
| payment_type | Payment method used by the customer. |
| payment_installments | Number of installments used for payment. |
| payment_value | Value of the payment record. |

### 3.5 Products Dataset

**Source File:** `olist_products_dataset.csv`

| Column Name | Description |
|---|---|
| product_id | Unique identifier for a product. |
| product_category_name | Product category name, originally in Portuguese. |
| product_name_lenght | Length of the product name, as recorded in the source dataset. |
| product_description_lenght | Length of the product description, as recorded in the source dataset. |
| product_photos_qty | Number of product photos. |
| product_weight_g | Product weight in grams. |
| product_length_cm | Product length in centimeters. |
| product_height_cm | Product height in centimeters. |
| product_width_cm | Product width in centimeters. |

### 3.6 Sellers Dataset

**Source File:** `olist_sellers_dataset.csv`

| Column Name | Description |
|---|---|
| seller_id | Unique identifier for a seller. |
| seller_zip_code_prefix | First five digits of the seller's postal code. |
| seller_city | City associated with the seller. |
| seller_state | Brazilian state associated with the seller. |

### 3.7 Order Reviews Dataset

**Source File:** `olist_order_reviews_dataset.csv`

| Column Name | Description |
|---|---|
| review_id | Identifier associated with a review. |
| order_id | Identifier of the reviewed order. |
| review_score | Customer review score, generally from 1 to 5. |
| review_comment_title | Title of the review, when provided. |
| review_comment_message | Review text, when provided. |
| review_creation_date | Date when the review survey was created. |
| review_answer_timestamp | Timestamp when the review was answered. |

### 3.8 Geolocation Dataset

**Source File:** `olist_geolocation_dataset.csv`

| Column Name | Description |
|---|---|
| geolocation_zip_code_prefix | Postal code prefix associated with a geographic record. |
| geolocation_lat | Latitude coordinate. |
| geolocation_lng | Longitude coordinate. |
| geolocation_city | City associated with the geographic record. |
| geolocation_state | Brazilian state associated with the geographic record. |

### 3.9 Product Category Translation Dataset

**Source File:** `product_category_name_translation.csv`

| Column Name | Description |
|---|---|
| product_category_name | Product category name in Portuguese. |
| product_category_name_english | Corresponding product category name in English. |

## 4. ETL Data Layers

| Layer | Purpose |
|---|---|
| Raw | Stores the original source CSV files. |
| Bronze | Stores the extracted source data in the project's initial processed format. |
| Silver | Stores cleaned and transformed data after data-quality processing. |
| Gold | Stores analytics-ready data structures for business reporting. |

## 5. Data Relationships

The primary relationships used in the project include:

- Customers are associated with orders through `customer_id`.
- Orders are associated with order items through `order_id`.
- Order items are associated with products through `product_id`.
- Order items are associated with sellers through `seller_id`.
- Orders are associated with payment records through `order_id`.
- Orders are associated with reviews through `order_id`.
- Product categories can be translated using `product_category_name`.

These relationships support customer, order, product, seller, payment, and review analysis.

## 6. Data Quality Considerations

The ETL pipeline checks data quality before preparing data for analytics.

- Identify missing or null values.
- Check duplicate records.
- Validate data types and timestamp columns.
- Standardize column names where required.
- Validate key relationships between datasets.
- Check whether transformations preserve the intended business meaning.

## 7. Gold Layer and Analytics

The Gold layer is intended to provide data suitable for SQL analysis and Power BI dashboards. Depending on the final implemented schema, it may include fact tables, dimension tables, and analytical views.

Potential business metrics include:

- Total sales value.
- Number of orders.
- Number of unique customers.
- Average order value.
- Product category performance.
- Seller performance.
- Payment method distribution.
- Customer review score distribution.

**Note:** The exact table names, column names, transformations, and metrics should match the final implemented Gold layer in Snowflake.

## 8. Conclusion

This data dictionary documents the source datasets, important columns, data relationships, ETL layers, and intended analytical use of the E-Commerce ETL project. It provides a reference for understanding the data throughout the pipeline, from source extraction to reporting.


## 9. Gold Layer Data Dictionary

The Gold layer is created using PySpark from the Silver layer Parquet datasets. It contains dimension datasets, a fact dataset, and a customer-level sales summary.

### 9.1 DIM_CUSTOMER

**Storage path:** `data/gold/dim_customer`

| Column | Description |
|---|---|
| customer_id | Identifier linking the customer record to orders. |
| customer_unique_id | Identifier representing a unique customer across orders. |
| customer_city | Customer's city. |
| customer_state | Customer's Brazilian state code or state name, depending on the saved transformation. |

### 9.2 DIM_PRODUCT

**Storage path:** `data/gold/dim_product`

| Column | Description |
|---|---|
| product_id | Unique product identifier. |
| product_category_name | Original product category name. |
| product_category_name_english | English translation of the product category, when available. |
| product_weight_g | Product weight in grams. |
| product_length_cm | Product length in centimeters. |
| product_height_cm | Product height in centimeters. |
| product_width_cm | Product width in centimeters. |

### 9.3 DIM_SELLER

**Storage path:** `data/gold/dim_seller`

| Column | Description |
|---|---|
| seller_id | Unique seller identifier. |
| seller_city | Seller's city. |
| seller_state | Seller's Brazilian state code. |

### 9.4 DIM_DATE

**Storage path:** `data/gold/dim_date`

| Column | Description |
|---|---|
| date | Order purchase timestamp stored under the column name `date`. |
| year | Year extracted from the purchase timestamp. |
| month | Numeric month extracted from the purchase timestamp. |
| month_name | Full month name. |
| day | Day of the month. |
| day_name | Full day name. |
| quarter | Calendar quarter extracted from the purchase timestamp. |

### 9.5 FACT_ORDERS

**Storage path:** `data/gold/fact_orders`

The fact dataset is built by joining the orders, customers, order items, products, sellers, payments, and reviews datasets.

Its intended purpose is to support order, product, seller, payment, and review analysis.

The exact columns and data types should be documented after inspecting the saved dataset schema. Because multiple datasets are joined, the row grain and duplicate column names must also be checked.

### 9.6 SALES_SUMMARY

**Storage path:** `data/gold/sales_summary`

This dataset groups the joined fact data by `customer_id`.

| Column | Description |
|---|---|
| customer_id | Customer identifier used to group the records. |
| total_orders | Distinct order count calculated for the customer. |
| total_sales | Sum of `payment_value`, rounded to two decimal places. |
| average_order_value | Average of `payment_value`, rounded to two decimal places. |

**Important:** The sales metrics are calculated from the joined fact dataset. Validate the joins and aggregation grain before treating these values as accurate business totals.

### 9.7 Gold Layer Validation

The following checks are used to confirm that the Gold datasets can be read and that their record counts can be retrieved:

- `dim_customer`
- `dim_product`
- `dim_seller`
- `dim_date`
- `fact_orders`
- `sales_summary`

The record counts should be captured from the actual execution output and recorded in the project validation report.
