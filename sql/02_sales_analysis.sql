-- =========================================
-- Retail Sales Analysis
-- File: 02_sales_analysis.sql
-- Purpose: Overall Sales Performance Analysis
-- Database: retail_sales
-- =========================================

USE retail_sales;


-- 1. Overall Sales Performance
-- =========================================
-- Calculate key sales metrics:
-- Total records, revenue, cost, profit, units sold,
-- average revenue, and average profit.

SELECT
    COUNT(*) AS Total_Records,
    SUM(Revenue) AS Total_Revenue,
    SUM(Cost) AS Total_Cost,
    SUM(Profit) AS Total_Profit,
    SUM(Units_Sold) AS Total_Units_Sold,
    AVG(Revenue) AS Average_Revenue,
    AVG(Profit) AS Average_Profit
FROM retail_sales_cleaned;


-- 2. Overall Profit Margin
-- =========================================
-- Calculate the overall profit margin.
-- NULLIF prevents division by zero.

SELECT
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,

    ROUND(
        SUM(Profit) / NULLIF(SUM(Revenue), 0) * 100,
        2
    ) AS Overall_Profit_Margin

FROM retail_sales_cleaned;


-- =========================================