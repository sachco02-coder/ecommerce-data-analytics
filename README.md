# E-Commerce Analytics --- End-to-End Data Analytics Project

## Project Overview

An end-to-end e-commerce analytics project built to transform
transaction-level data into business insights using **Excel, Python,
SQL, and Power BI**.

The project analyzes sales, profit, customers, products, categories,
regions, discounts, shipping, payment methods, and returns.

## Business Problem

Raw e-commerce transactions do not directly explain business
performance. The goal of this project is to identify revenue and profit
drivers, understand customer behavior, evaluate product performance,
analyze regional and operational performance, and provide actionable
recommendations.

## Objectives

-   Analyze sales and profitability
-   Identify top and loss-making products
-   Analyze new and returning customers
-   Identify high-value customers
-   Compare categories, sub-categories and regions
-   Evaluate discount versus profitability
-   Analyze shipping performance and shipping cost
-   Analyze returns and payment methods
-   Build an interactive Power BI dashboard
-   Generate business recommendations

## Dataset

-   **Rows:** 30,000
-   **Columns:** 33
-   **Domain:** E-commerce transactions

Major fields include:

`Order_ID`, `Order_Date`, `Ship_Date`, `Customer_ID`, `Customer_Name`,
`Segment`, `State`, `City`, `Region`, `Product_ID`, `Category`,
`Sub_Category`, `Product_Name`, `Quantity`, `Discount`, `Sales`, `Cost`,
`Profit`, `Shipping_Cost`, `Payment_Mode`, `Return_Status`, `Rating`,
`Year`, `Month`, `Quarter`, `Year_Month`, `First_Order_Date`,
`Customer_Type`.

## Tools & Technologies

  Tool                   Purpose
  ---------------------- --------------------------------------------------------
  Excel                  Data cleaning and validation
  Python                 Data cleaning, transformation and exploratory analysis
  Pandas                 Data manipulation
  NumPy                  Numerical analysis
  Matplotlib / Seaborn   Exploratory visualization
  MySQL                  Business analysis with SQL
  Power BI               Interactive dashboard
  DAX                    KPI calculations

## Project Workflow

``` text
Raw E-Commerce Data
        ↓
Excel Cleaning & Validation
        ↓
Python Data Preparation & EDA
        ↓
MySQL Business Analysis
        ↓
Power BI Data Model & DAX
        ↓
Interactive Dashboard
        ↓
Business Insights & Recommendations
```

## Excel

The Excel stage was used for initial data preparation, validation and
quality checks.

Output:

`ecommerce_cleaned.xlsx`

## Python

Python was used to:

-   Load and inspect the dataset
-   Validate data types
-   Handle data-quality checks
-   Check duplicates
-   Transform date fields
-   Create analytical fields
-   Perform exploratory analysis
-   Export the final analytical dataset

Outputs:

-   `ecommerce_final_data.csv`
-   `ecommerce_mysql_ready.csv`

## SQL

MySQL was used to answer **50 business questions**.

SQL concepts demonstrated:

-   SELECT / WHERE
-   GROUP BY / HAVING
-   Aggregate functions
-   CASE expressions
-   Subqueries
-   Joins
-   CTEs
-   Window functions
-   Ranking and comparative analysis

## Power BI Dashboard

The final Power BI report contains four pages:

### 1. Executive Overview

-   Total Sales
-   Total Profit
-   Profit Margin
-   Total Orders
-   Total Customers
-   Average Order Value
-   Units Sold
-   Return Rate
-   Monthly Sales Trend
-   Sales and Profit by Category
-   Sales by Region

### 2. Customer Analytics

-   New Customers
-   Returning Customers
-   Average Customer Sales
-   Average Orders per Customer
-   New vs Returning Customers
-   Top Customers by Sales
-   Top Customers by Profit
-   Customer Sales vs Profitability
-   Sales and Profit by Segment

### 3. Product & Profitability

-   Total Products
-   Total Categories
-   Average Discount
-   Loss-Making Orders
-   Loss Amount
-   Top Products by Sales
-   Top Products by Profit
-   Loss-Making Products
-   Profit by Sub-Category
-   Discount vs Profitability
-   Product Sales vs Profitability

### 4. Geography & Operations

-   Average Shipping Days
-   Total Shipping Cost
-   Returned Orders
-   Return Rate
-   Average Shipping Cost
-   Sales and Profit by Region
-   Top States by Sales
-   Sales by Shipping Mode
-   Average Delivery Time
-   Returned vs Non-Returned Orders
-   Sales by Payment Method
-   Sales vs Shipping Cost by State

## Key Dashboard KPIs

  KPI                         Value
  --------------------- -----------
  Total Sales             \$324.15M
  Total Profit             \$71.99M
  Profit Margin              22.21%
  Total Orders                  30K
  Total Customers                6K
  Average Order Value      \$10.81K
  Units Sold                    55K
  Return Rate                    7%

## Key Business Insights

1.  The dashboard reports approximately **\$324.15M in sales** and
    **\$71.99M in profit**.
2.  The overall dashboard profit margin is **22.21%**.
3.  Customer analysis separates new and returning customers for
    acquisition and retention decisions.
4.  Product analysis highlights high-performing and loss-making
    products.
5.  Discount-versus-profit analysis can support margin-aware pricing
    decisions.
6.  Regional analysis helps compare commercial performance across
    operating regions.
7.  Shipping analysis connects delivery time with shipping cost.
8.  A return rate of approximately **7%** makes return analysis an
    important operational KPI.

## Business Recommendations

-   Prioritize profitable products and categories rather than sales
    volume alone.
-   Investigate loss-making products through pricing, cost, discount and
    return drivers.
-   Focus customer retention on high-value customers.
-   Establish discount thresholds that protect profit margins.
-   Compare regional performance and replicate successful strategies.
-   Evaluate shipping modes using both delivery time and cost.
-   Investigate products and categories with high return rates.

## Project Structure

``` text
E-Commerce Analytics Project/
│
├── 1_Excel/
│   └── ecommerce_cleaned.xlsx
│
├── 2_SQL/
│   └── SQL_Queries.sql
│
├── 3_Python/
│   ├── Ecommerce_Analysis.ipynb
│   ├── ecommerce_final_data.csv
│   └── ecommerce_mysql_ready.csv
│
├── 4_PowerBI/
│   └── E-Commerce_Analytics_Dashboard.pbix
│
├── 5_Documentation/
│
└── 6_Reports/
    ├── E-Commerce_Analytics_Final_Report.docx
    └── E-Commerce_Analytics_Project_Presentation.pptx
```

## Data Quality Note

The Python/Power BI analytical dataset contains 30,000 rows. The MySQL
import contains 29,762 rows because of a local-file import limitation
encountered in MySQL Workbench. This difference is documented for
transparency.

## Skills Demonstrated

**Excel \| Python \| Pandas \| NumPy \| SQL \| MySQL \| Power BI \| DAX
\| Data Cleaning \| EDA \| Data Visualization \| Business Analysis**

## Author

**Data Analyst Portfolio Project**
