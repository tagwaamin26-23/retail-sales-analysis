-- =========================================
-- Retail Sales Analysis
-- File: 04_regional_analysis.sql
-- Purpose: Regional Sales Performance Analysis
-- Database: retail_sales
-- =========================================

USE retail_sales;


-- 1. Regional Sales Performance
-- =========================================
-- Calculate total revenue, total profit,
-- and total units sold for each region.
-- Exclude records with unknown regions.

SELECT
    Region,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    SUM(Units_Sold) AS Total_Units_Sold

FROM retail_sales_cleaned

WHERE Region <> 'Unknown'

GROUP BY Region

ORDER BY Total_Revenue DESC;


-- 2. Regional Profit Margin Analysis
-- =========================================
-- Calculate the profit margin for each region.
-- This helps compare regional profitability.

SELECT
    Region,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,

    ROUND(
        SUM(Profit) / NULLIF(SUM(Revenue), 0) * 100,
        2
    ) AS Profit_Margin_Percentage

FROM retail_sales_cleaned

WHERE Region <> 'Unknown'

GROUP BY Region

ORDER BY Profit_Margin_Percentage DESC;


-- 3. Regional Revenue Compared to Average
-- =========================================
-- Identify regions with revenue above
-- the average revenue across all known regions.
-- Uses a CTE and CROSS JOIN.

WITH Regional_Sales AS (

    SELECT
        Region,
        SUM(Revenue) AS Total_Revenue

    FROM retail_sales_cleaned

    WHERE Region <> 'Unknown'

    GROUP BY Region

),

Average_Regional_Revenue AS (

    SELECT
        AVG(Total_Revenue) AS Average_Revenue

    FROM Regional_Sales

)

SELECT
    RS.Region,
    RS.Total_Revenue,
    AR.Average_Revenue,

    CASE
        WHEN RS.Total_Revenue > AR.Average_Revenue
            THEN 'Above Average'
        ELSE 'Below Average'
    END AS Revenue_Performance

FROM Regional_Sales RS

CROSS JOIN Average_Regional_Revenue AR

ORDER BY RS.Total_Revenue DESC;


-- =========================================