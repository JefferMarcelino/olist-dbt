# Olist dbt Project

This project was created purely as a study project to learn and practice core dbt (Data Build Tool) and analytics engineering concepts, using the [Olist Brazilian E-Commerce Dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

## Project Structure

This project follows a standard multi-layer dbt architecture:

- **Staging (`models/staging/`)**: Cleaned, standardized views representing raw source tables from the Olist dataset.
- **Intermediate (`models/intermediate/`)**: Transformation and joining logic (e.g., `int_products`).
- **Marts (`models/marts/`)**: Final analytical tables structured as dimensional models:
  - **Dimensions (`dim_*`)**: `dim_customers`, `dim_products`, `dim_sellers`, `dim_zip_prefix`
  - **Facts (`fact_*`)**: `fact_orders`, `fact_order_items`, `fact_payments`

## Technologies Used

- **dbt-core**: For SQL transformations.
- **dbt-postgres**: As the database adapter.
- **uv**: For Python dependency management.

## Getting Started

### 1. Prerequisites
Ensure you have `uv` installed, or use a Python virtual environment.

### 2. Installation
Install the project dependencies:
```bash
uv pip install -e .
```

### 3. Configuration
Set up your connection profile in your `~/.dbt/profiles.yml` file under the name `olist`.

### 4. Run the Project
```bash
# Run all models
dbt run

# Run tests
dbt test

# Generate documentation
dbt docs generate
dbt docs serve
```
