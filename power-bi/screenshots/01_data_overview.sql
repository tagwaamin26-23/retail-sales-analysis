-- =========================================
-- Retail Sales Analysis
-- File: 01_data_overview.sql
-- Purpose: Data Overview and Quality Assessment
-- Database: retail_sales
-- =========================================

USE retail_sales;


-- 1. Total Number of Records
-- =========================================
-- Count the total number of records
-- in the cleaned retail sales dataset.

SELECT
    COUNT(*) AS Total_Records

FROM retail_sales_cleaned;


-- 2. Missing Values Assessment
-- =========================================
-- Identify missing values across important columns.
-- This helps assess the completeness of the dataset.

SELECT
    COUNT(*) AS Total_Records,

    SUM(Region IS NULL) AS Missing_Region,
    SUM(Product IS NULL) AS Missing_Product,
    SUM(Salesperson IS NULL) AS Missing_Salesperson,
    SUM(Units_Sold IS NULL) AS Missing_Units,
    SUM(Unit_Price IS NULL) AS Missing_Unit_Price,
    SUM(Revenue IS NULL) AS Missing_Revenue,
    SUM(Cost IS NULL) AS Missing_Cost,
    SUM(Profit IS NULL) AS Missing_Profit

FROM retail_sales_cleaned;


-- 3. Unknown Values Assessment
-- =========================================
-- Count records with unknown categorical values.
-- Unknown values were retained during data cleaning
-- to preserve records with incomplete descriptions.

SELECT
    COUNT(*) AS Total_Records,

    SUM(Region = 'Unknown') AS Unknown_Regions,
    SUM(Product = 'Unknown') AS Unknown_Products,
    SUM(Salesperson = 'Unknown') AS Unknown_Salespeople

FROM retail_sales_cleaned;


-- 4. Date Range and Numeric Values Overview
-- =========================================
-- Examine the date range and minimum/maximum
-- values of important numerical columns.
-- This provides an initial overview of the data.

SELECT
    MIN(Date) AS First_Date,
    MAX(Date) AS Last_Date,

    MIN(Units_Sold) AS Min_Units_Sold,
    MAX(Units_Sold) AS Max_Units_Sold,

    MIN(Revenue) AS Min_Revenue,
    MAX(Revenue) AS Max_Revenue,

    MIN(Profit) AS Min_Profit,
    MAX(Profit) AS Max_Profit

FROM retail_sales_cleaned;


-- =========================================