# Retail Sales Analysis

This project is about analyzing retail sales data for 2024 using Python, SQL, and Power BI.

I worked on this project to practice the data analysis process, starting with cleaning the dataset, exploring the data, writing SQL queries, and finally building an interactive Power BI dashboard.

The analysis focuses on sales, profit, products, regions, and salesperson performance.

## Project Objectives

I wanted to use the available sales data to answer a few business questions:

- Which regions generate the highest revenue and profit?
- Which products perform best in terms of sales and profitability?
- How do revenue and profit change from month to month?
- Which salespeople contribute the most to overall performance?
- What can these results tell us about the business?

## Dataset

The dataset is the **Global Superstore Sales Dataset**, obtained from Kaggle.

[View the dataset on Kaggle](https://www.kaggle.com/datasets/akelvarghese/global-superstore-sales-dataset)

It contains 2,000 records covering the period from January to December 2024.

The dataset includes the following columns:

- Date
- Region
- Product
- Salesperson
- Units Sold
- Unit Price
- Category
- Revenue
- Cost
- Profit

After cleaning and preparation, the final dataset contained **1,921 records**.

## Tools Used

- **Python (Pandas):** Used for cleaning the data and performing exploratory analysis.
- **MySQL:** Used to write SQL queries and analyze sales performance.
- **Power BI:** Used to create an interactive dashboard.
- **GitHub:** Used to organize and share the project files.

## Project Steps

### 1. Data Cleaning – Python

I started by checking the dataset for missing values, inconsistent entries, spelling mistakes, and duplicate records.

The main cleaning tasks included:

- Standardizing categorical values.
- Correcting spelling inconsistencies.
- Handling missing values.
- Checking and correcting negative sales quantities.
- Removing records that could not be reliably used in the analysis.

The cleaned dataset was then used in the following analysis steps.

### 2. Exploratory Data Analysis – Python

I explored the data to get an initial understanding of the business performance.

The analysis covered:

- Overall revenue, cost, and profit.
- Sales performance across regions.
- Product and category performance.
- Monthly revenue and profit.
- Salesperson performance.
- The relationship between revenue and profit.

### 3. SQL Analysis – MySQL

I used MySQL to explore the cleaned data and answer different business questions.

The queries included:

- Aggregate functions and GROUP BY.
- Filtering and conditional statements.
- JOINs and subqueries.
- Common Table Expressions (CTEs).
- Window functions and ranking.
- Monthly comparisons using LAG.

### 4. Power BI Dashboard

I built a dashboard consisting of three pages:

**Page 1 – Sales Overview**

Shows the main performance indicators, monthly revenue and profit, and revenue distribution across regions and categories.

**Page 2 – Product & Regional Analysis**

Focuses on product revenue, profit margins, and comparisons between regional performance.

**Page 3 – Salesperson Performance**

Compares salespeople based on revenue, profit, and profit margin.

I also added interactive filters and synchronized them across the three pages.

## Key Results

Some of the main results from the analysis were:

| Metric | Result |
|---|---:|
| Total Revenue | 20.72M |
| Total Profit | 5.23M |
| Total Cost | 15.49M |
| Total Units Sold | 19,404 |
| Profit Margin | 25.22% |
| Total Records | 1,921 |

## Some Findings

- West had the highest revenue and profit among the four regions.
- South had the lowest revenue, but its profit margin was slightly higher than the other regions.
- Tablets generated the highest revenue among the products.
- Smartwatches generated the highest total profit.
- August had the highest monthly revenue, while June had the highest monthly profit.
- Grace had the highest revenue and profit among the salespeople.

One interesting observation was that the month with the highest revenue was not the month with the highest profit. This shows why looking at revenue alone is not enough to understand business performance.

## Repository Structure

```text
retail-sales-analysis/
│
├── retail_sales_analysis.ipynb
├── retail_sales_cleaned.csv
├── README.md
│
├── sql/
│   ├── 01_data_overview.sql
│   ├── 02_sales_analysis.sql
│   ├── 03_product_analysis.sql
│   ├── 04_regional_analysis.sql
│   ├── 05_advanced_sql_analysis.sql
│   └── README.md
│
└── power-bi/
    ├── Retail_Sales_Dashboard.pbix
    ├── README.md
    │
    └── screenshots/
        ├── README.md
        ├── 01_sales_overview.png
        ├── 02_product_regional_analysis.png
        └── 03_salesperson_performance.png
```

## Project Files

The repository includes the Jupyter Notebook, cleaned dataset, SQL scripts, and Power BI dashboard.

**Project Focus:** Data Analysis | SQL | Python | Power BI
