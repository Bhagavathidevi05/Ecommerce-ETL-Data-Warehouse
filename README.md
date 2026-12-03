# E-Commerce ETL Data Warehouse

## Project Overview

This project implements an end-to-end E-Commerce ETL Data Warehouse using Python, SQL, Parquet, and Snowflake.

The project follows a Medallion Architecture with three layers: Bronze, Silver, and Gold. It transforms raw e-commerce data into structured, validated datasets for analytics and reporting.

## Technologies Used

- **Python** – Data extraction and transformation
- **SQL** – Data cleaning, transformation, and validation
- **Parquet** – Storage of processed datasets
- **Snowflake** – Cloud data warehouse
- **Jupyter Notebook** – Development and execution of the ETL workflow
- **Git and GitHub** – Version control and project documentation

## ETL Architecture

The project follows the Medallion Architecture:

### 1. Bronze Layer
- Loads raw datasets into Snowflake.
- Preserves the original source data.
- Contains 9 tables.
- Total records loaded: 1,550,922.

### 2. Silver Layer
- Cleans and transforms the Bronze data.
- Performs data quality checks and validation.
- Contains 9 processed tables.
- Validates duplicate records, missing values, and date fields.

### 3. Gold Layer
- Creates analytical dimensions and fact tables.
- Builds datasets suitable for reporting and business analysis.
- Contains 4 dimension tables and 2 fact tables.

## Gold Layer Tables

**Dimension Tables**
- DIM_CUSTOMERS
- DIM_PRODUCTS
- DIM_SELLERS
- DIM_DATE

**Fact Tables**
- FACT_ORDERS
- FACT_ORDERS_ORDER_LEVEL

## Data Validation Results

| Validation Metric | Result |
|---|---:|
| Order-level fact records | 99,441 |
| Distinct orders | 99,441 |
| Duplicate order IDs | 0 |
| Total payment amount | 16,008,872.12 |
| Total item price | 13,591,643.70 |
| Total freight | 2,251,909.54 |

Additional validation confirmed that the order-level fact table contains no NULL values for order ID, customer ID, payment, item price, or freight.

## Snowflake Evidence

Screenshots of the Snowflake tables and validation results are available in the `docs/images/` folder.

- Bronze Layer: `docs/images/bronze_layer_tables.png`
- Silver Layer: `docs/images/silver_layer_tables.png`
- Gold Layer: `docs/images/gold_layer_tables.png`
- Gold Data Validation: `docs/images/gold_data_validation.png`

## Project Outcome

- Built a complete Bronze → Silver → Gold ETL pipeline.
- Loaded and validated data in Snowflake.
- Created dimension and fact tables for analytical use.
- Performed data quality and financial validation.
- Documented the project with Snowflake evidence screenshots.

## Future Improvements

- Build interactive dashboards using Power BI.
- Add automated ETL execution.
- Implement incremental data loading.

---

**Author:** Bhagavathi Devi

**GitHub Repository:** https://github.com/Bhagavathidevi05/Ecommerce-ETL-Data-Warehouse

---

## Snowflake Implementation Evidence

### 1. Bronze Layer
![Bronze Layer Tables](docs/images/bronze_layer_tables.png)

### 2. Silver Layer
![Silver Layer Tables](docs/images/silver_layer_tables.png)

### 3. Gold Layer
![Gold Layer Tables](docs/images/gold_layer_tables.png)

### 4. Gold Data Validation
![Gold Data Validation](docs/images/gold_data_validation.png)
