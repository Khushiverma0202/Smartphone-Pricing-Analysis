# Smartphone-Pricing-Analysis
Business analytics project using Python and SQL to analyse smartphone pricing, technical specifications, brand positioning and retail platforms through EDA, data visualisation and multiple linear regression.
# Smartphone Pricing and Market Analysis Using Python and SQL

## 1. Project Information

| Particular | Details |
|---|---|
| Student Name | Khushi Verma |
| Roll Number | 26PGDM076 |
| Institute | Fortune Institute of International Business |
| Programme | PGDM |
| Subject | Data Analytics for Managers Using Python |
| Faculty | Dr. Wajid Ali |
| Industry | Consumer Electronics and E-commerce |
| Analytical Tools | Python and SQL |
| Dataset | Phones 2024 |

## 2. Project Overview

**Industry:** Smartphone and consumer electronics market.

**Area of analysis:** Smartphone pricing, technical specifications, brand positioning and online retail platforms.

**Target variable:** Smartphone price in USD.

**Analytical approach:** Descriptive statistics, exploratory data analysis, multiple linear regression and relational database analysis using SQLite.

Add a short explanation in your own words about why smartphone pricing analysis is important for businesses and retailers.

## 3. Business Problem

Consider the following aspects while explaining the business problem:

- Price differences across smartphone brands.
- Variation in prices across online retail platforms.
- Relationship between technical specifications and smartphone prices.
- Identification of important pricing factors.
- Data-driven pricing and product positioning decisions.

## 4. Research Question

How are smartphone technical specifications, brand identity and retail platforms associated with smartphone prices?

## 5. Project Objectives

- Examine smartphone price distribution.
- Compare pricing across smartphone brands.
- Analyse differences across retail platforms.
- Examine the relationship between technical specifications and prices.
- Develop multiple linear regression models.
- Compare regression models with and without interaction effects.
- Perform business analysis using SQL.
- Identify relevant managerial implications.

## 6. Dataset Description

| Dataset Attribute | Details |
|---|---|
| Dataset Name | Phones 2024 |
| Dataset Provider | Kaggle |
| Dataset Author | Jakub Khalponiak |
| Total Observations | 1,708 |
| Total Variables | 38 |
| Smartphone Brands | 22 |
| Retail Platforms | 8 |
| Dependent Variable | price_usd |
| File Format | CSV |
| Licence | Open Data Commons Database Contents License v1.0 |

### Dataset Source

https://www.kaggle.com/datasets/jakubkhalponiak/phones-2024

### Dataset Licence

https://opendatacommons.org/licenses/dbcl/1-0/

### Important Variables

| Variable | Description | Type |
|---|---|---|
| price_usd | Smartphone listing price in USD | Numerical |
| phone_brand | Smartphone brand | Categorical |
| phone_model | Smartphone model | Categorical |
| store | Retail platform | Categorical |
| ram | RAM capacity | Numerical |
| storage | Internal storage capacity | Numerical |
| battery | Battery capacity | Numerical |
| display_size | Screen size | Numerical |
| ppi_density | Pixel density | Numerical |
| os_type | Operating system | Categorical |
| year | Launch year | Numerical |

## 7. Project Methodology

The project workflow consists of the following stages:

1. Dataset collection and loading
2. Data inspection
3. Data cleaning and preparation
4. Descriptive statistical analysis
5. Exploratory data analysis
6. Correlation analysis
7. Multiple linear regression
8. Interaction effect analysis
9. Model comparison and validation
10. SQL database creation
11. SQL-based business analysis
12. Managerial interpretation

## 8. Data Cleaning and Preparation

The data preparation stage includes:

- Examination of dataset dimensions.
- Identification of numerical and categorical variables.
- Checking missing values.
- Checking duplicate records.
- Examination of price outliers using the IQR method.
- Preparation of variables for regression analysis.
- Exclusion of price-derived variables from regression predictors to avoid data leakage.

Explain your decisions regarding missing values, outliers and tablet observations using your notebook results.

## 9. Descriptive Statistical Analysis

The descriptive analysis covers:

- Mean
- Median
- Mode
- Standard deviation
- Minimum and maximum values
- Range
- Quartiles
- Categorical frequency distributions

### Price Statistics

| Statistical Measure | Result |
|---|---|
| Mean | Add verified result |
| Median | Add verified result |
| Standard Deviation | Add verified result |
| Minimum Price | Add verified result |
| Maximum Price | Add verified result |

## 10. Exploratory Data Analysis

The visual analysis examines the following areas:

- Smartphone price distribution.
- Identification of price outliers.
- Brand-wise listing distribution.
- Store-wise listing distribution.
- Average smartphone price by brand.
- Average smartphone price by retail platform.
- RAM and smartphone price.
- Storage and smartphone price.
- Battery capacity and pricing.
- Display size and pricing.
- Operating system and average price.
- Launch year and average price.
- Correlation between numerical variables.

Visualisation libraries used include Matplotlib and Seaborn.

## 11. Multiple Linear Regression

### Model 1: Regression Without Interaction

Dependent variable: Smartphone price in USD.

Independent variables:

- RAM
- Storage
- Battery capacity
- Display size
- Pixel density
- Smartphone brand
- Retail platform

Categorical predictors are incorporated through categorical encoding in the regression model.

### Model 2: Regression With Interaction

The second regression model includes an interaction between RAM capacity and smartphone brand.

The interaction term allows the estimated relationship between RAM and price to vary across brands.

### Model Comparison

| Evaluation Metric | Without Interaction | With Interaction |
|---|---|---|
| R-squared | Verify from notebook | Verify from notebook |
| Adjusted R-squared | Verify from notebook | Verify from notebook |
| AIC | Verify from notebook | Verify from notebook |
| BIC | Verify from notebook | Verify from notebook |
| RMSE | Verify from notebook | Verify from notebook |
| MAE | Verify from notebook | Verify from notebook |
| Test RMSE | Verify from notebook | Verify from notebook |

### Model Diagnostics

- Residual analysis
- Actual versus predicted values
- Statistical significance of predictors
- Comparison of model performance
- Group-based train-test validation

Add your preferred model and explain your selection using the evaluation metrics. Discuss the statistical warning associated with the interaction model.

## 12. SQL Database Design

SQLite is used to organise the smartphone dataset into three related tables.

### Smartphones Table

| Column | Description |
|---|---|
| phone_id | Primary key |
| phone_brand | Smartphone brand |
| phone_model | Smartphone model |
| ram | RAM capacity |
| storage | Storage capacity |
| battery | Battery capacity |
| display_size | Screen size |
| os_type | Operating system |

### Stores Table

| Column | Description |
|---|---|
| store_id | Primary key |
| store_name | Retail platform name |

### Price Listings Table

| Column | Description |
|---|---|
| listing_id | Primary key |
| phone_id | Foreign key |
| store_id | Foreign key |
| price_usd | Listing price |

### Database Relationships

```mermaid
erDiagram
    SMARTPHONES ||--o{ PRICE_LISTINGS : contains
    STORES ||--o{ PRICE_LISTINGS : provides
    SMARTPHONES {
        INTEGER phone_id PK
        TEXT phone_brand
        TEXT phone_model
    }
    STORES {
        INTEGER store_id PK
        TEXT store_name
    }
    PRICE_LISTINGS {
        INTEGER listing_id PK
        INTEGER phone_id FK
        INTEGER store_id FK
        REAL price_usd
    }
```

## 13. SQL Business Analysis

The SQL analysis includes the following concepts:

| SQL Concept | Application |
|---|---|
| SELECT | Retrieving records |
| WHERE | Filtering records |
| ORDER BY | Sorting smartphone prices |
| LIMIT | Selecting top-priced listings |
| AND / OR | Applying multiple conditions |
| IN | Selecting specified brands |
| BETWEEN | Analysing price ranges |
| LIKE | Searching smartphone model names |
| IS NULL | Identifying missing values |
| COALESCE | Handling null values |
| COUNT | Counting records |
| AVG | Calculating average prices |
| SUM | Calculating aggregate values |
| MIN / MAX | Identifying price extremes |
| ROUND | Formatting numerical results |
| CASE | Creating price segments |
| GROUP BY | Brand and store-level analysis |
| HAVING | Filtering aggregated results |
| INNER JOIN | Combining related records |
| LEFT JOIN | Examining matched and unmatched records |

### SQL Business Applications

- Brand-wise average price analysis.
- Retail platform pricing comparison.
- RAM-based pricing analysis.
- Storage-based pricing analysis.
- Premium smartphone segment analysis.

SQL results are exported into Excel and CSV files for further analysis.
15. Managerial Recommendations

Develop at least three recommendations based on your findings.

Consider pricing strategy, product positioning, technical specifications, customer segmentation and competitor benchmarking.

16. Project Limitations

Discuss the following limitations in your own words:

Unequal representation of brands and retail platforms.

Listing prices rather than actual sales transactions.

Repeated smartphone models across configurations and stores.

Absence of customer demand and profitability information.

Statistical limitations of interaction effects.

Association does not establish causation.

17. Repository Structure

Smartphone-Pricing-Analysis/
|
|-- data/
|   |-- Dataset source information
|
|-- notebooks/
|   |-- smartphone-pricing-analysis-kaggle.ipynb
|
|-- sql/
|   |-- schema.sql
|   |-- queries.sql
|
|-- outputs/
|   |-- SQL_Brand_Price_Analysis.csv
|   |-- SQL_Query_Results.xlsx
|
|-- requirements.txt
|-- README.md
|-- .gitignore

18. Tools and Technologies

Technology

Purpose

Python

Data analysis

Pandas

Data manipulation

NumPy

Numerical operations

Matplotlib

Data visualisation

Seaborn

Statistical visualisation

Statsmodels

Regression analysis

Scikit-learn

Model evaluation

SQLite

Relational database analysis

OpenPyXL

Excel output handling

Kaggle

Notebook execution

GitHub

Version control and documentation

19. Instructions to Run the Project

Using Kaggle

Open the Kaggle notebook using the link below.

Create an editable copy of the notebook.

Attach the Phones 2024 dataset.

Run all notebook cells sequentially.

Review the statistical analysis and visualisations.

Review SQL query results.

Access generated files through the Output tab.

Using a Local Python Environment

Install the required Python libraries:

pip install -r requirements.txt

Download the original dataset from Kaggle and update the dataset path in the notebook to match its local location.

Open the notebook using Jupyter Notebook and execute all cells sequentially.

20. Kaggle Notebook

Successfully executed notebook:

https://www.kaggle.com/code/khushiverma02/smartphone-pricing-analysis-kaggle/notebook?scriptVersionId=377772343

21. GitHub Repository

https://github.com/Khushiverma0202/Smartphone-Pricing-Analysis

22. References

Kaggle – Phones 2024 Dataset

Python Documentation

Pandas Documentation

Statsmodels Documentation

SQLite Documentation

Course lecture materials


