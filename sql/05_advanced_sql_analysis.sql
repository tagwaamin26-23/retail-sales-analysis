-- =========================================
-- Retail Sales Analysis
-- File: 05_advanced_sql_analysis.sql
-- Purpose: Advanced SQL Analysis
-- Database: retail_sales
-- =========================================

USE retail_sales;


-- 1. Regional Sales Using CTE
-- =========================================
-- Calculate total revenue and profit
-- for each known region using a CTE.

WITH Regional_Sales AS (

    SELECT
        Region,
        SUM(Revenue) AS Total_Revenue,
        SUM(Profit) AS Total_Profit

    FROM retail_sales_cleaned

    WHERE Region <> 'Unknown'

    GROUP BY Region

)

SELECT *
FROM Regional_Sales
ORDER BY Total_Revenue DESC;


-- 2. Multiple CTEs: Regions Above Average Revenue
-- =========================================
-- Calculate regional revenue and identify
-- regions performing above the average.

WITH Regional_Sales AS (

    SELECT
        Region,
        SUM(Revenue) AS Total_Revenue

    FROM retail_sales_cleaned

    WHERE Region <> 'Unknown'

    GROUP BY Region

),

Average_Revenue AS (

    SELECT
        AVG(Total_Revenue) AS Avg_Revenue

    FROM Regional_Sales

)

SELECT
    RS.Region,
    RS.Total_Revenue,
    AR.Avg_Revenue

FROM Regional_Sales RS

CROSS JOIN Average_Revenue AR

WHERE RS.Total_Revenue > AR.Avg_Revenue

ORDER BY RS.Total_Revenue DESC;


-- 3. Product Ranking Using ROW_NUMBER()
-- =========================================
-- Rank products based on total profit.

WITH Product_Profit AS (

    SELECT
        Product,
        SUM(Profit) AS Total_Profit

    FROM retail_sales_cleaned

    WHERE Product <> 'Unknown'

    GROUP BY Product

)

SELECT
    Product,
    Total_Profit,

    ROW_NUMBER() OVER (
        ORDER BY Total_Profit DESC
    ) AS Profit_Rank

FROM Product_Profit

ORDER BY Profit_Rank;


-- 4. Comparing ROW_NUMBER(), RANK(), and DENSE_RANK()
-- =========================================
-- Demonstrate the differences between ranking
-- functions when products have tied profits.

WITH Sales_Example AS (

    SELECT 'Product A' AS Product, 100 AS Profit
    UNION ALL
    SELECT 'Product B', 90
    UNION ALL
    SELECT 'Product C', 90
    UNION ALL
    SELECT 'Product D', 80

)

SELECT
    Product,
    Profit,

    ROW_NUMBER() OVER (
        ORDER BY Profit DESC
    ) AS Row_Num,

    RANK() OVER (
        ORDER BY Profit DESC
    ) AS Profit_Rank,

    DENSE_RANK() OVER (
        ORDER BY Profit DESC
    ) AS Dense_Ranking

FROM Sales_Example;


-- 5. Product Ranking Within Each Region
-- =========================================
-- Rank products by total profit separately
-- within each region using PARTITION BY.

WITH Regional_Product_Profit AS (

    SELECT
        Region,
        Product,
        SUM(Profit) AS Total_Profit

    FROM retail_sales_cleaned

    WHERE Region <> 'Unknown'
      AND Product <> 'Unknown'

    GROUP BY
        Region,
        Product

)

SELECT
    Region,
    Product,
    Total_Profit,

    RANK() OVER (
        PARTITION BY Region
        ORDER BY Total_Profit DESC
    ) AS Product_Rank

FROM Regional_Product_Profit

ORDER BY
    Region,
    Product_Rank;


-- 6. Top 3 Products by Profit in Each Region
-- =========================================
-- Use CTE and RANK() to identify
-- the top 3 products within each region.

WITH Product_Profit AS (

    SELECT
        Region,
        Product,
        SUM(Profit) AS Total_Profit

    FROM retail_sales_cleaned

    WHERE Region <> 'Unknown'
      AND Product <> 'Unknown'

    GROUP BY
        Region,
        Product

),

Ranked_Products AS (

    SELECT
        Region,
        Product,
        Total_Profit,

        RANK() OVER (
            PARTITION BY Region
            ORDER BY Total_Profit DESC
        ) AS Product_Rank

    FROM Product_Profit

)

SELECT
    Region,
    Product,
    Total_Profit,
    Product_Rank

FROM Ranked_Products

WHERE Product_Rank <= 3

ORDER BY
    Region,
    Product_Rank;


-- 7. Monthly Revenue Comparison Using LAG()
-- =========================================
-- Retrieve the previous month's revenue
-- for month-over-month comparison.

WITH Monthly_Sales AS (

    SELECT
        MONTH(Date) AS Sales_Month,
        MONTHNAME(Date) AS Month_Name,
        SUM(Revenue) AS Total_Revenue

    FROM retail_sales_cleaned

    GROUP BY
        MONTH(Date),
        MONTHNAME(Date)

)

SELECT
    Sales_Month,
    Month_Name,
    Total_Revenue,

    LAG(Total_Revenue) OVER (
        ORDER BY Sales_Month
    ) AS Previous_Month_Revenue

FROM Monthly_Sales

ORDER BY Sales_Month;


-- 8. Month-over-Month Revenue Growth
-- =========================================
-- Calculate the percentage change in revenue
-- compared to the previous month.

WITH Monthly_Sales AS (

    SELECT
        MONTH(Date) AS Sales_Month,
        MONTHNAME(Date) AS Month_Name,
        SUM(Revenue) AS Total_Revenue

    FROM retail_sales_cleaned

    GROUP BY
        MONTH(Date),
        MONTHNAME(Date)

),

Monthly_Comparison AS (

    SELECT
        Sales_Month,
        Month_Name,
        Total_Revenue,

        LAG(Total_Revenue) OVER (
            ORDER BY Sales_Month
        ) AS Previous_Month_Revenue

    FROM Monthly_Sales

)

SELECT
    Sales_Month,
    Month_Name,
    Total_Revenue,
    Previous_Month_Revenue,

    ROUND(
        (
            (Total_Revenue - Previous_Month_Revenue)
            / NULLIF(Previous_Month_Revenue, 0)
        ) * 100,
        2
    ) AS MoM_Growth_Percentage

FROM Monthly_Comparison

ORDER BY Sales_Month;


-- 9. Next Month Revenue Using LEAD()
-- =========================================
-- Retrieve the next month's revenue
-- using the LEAD() window function.

SELECT
    MONTH(Date) AS Sales_Month,
    MONTHNAME(Date) AS Month_Name,
    SUM(Revenue) AS Total_Revenue,

    LEAD(SUM(Revenue)) OVER (
        ORDER BY MONTH(Date)
    ) AS Next_Month_Revenue

FROM retail_sales_cleaned

GROUP BY
    MONTH(Date),
    MONTHNAME(Date)

ORDER BY Sales_Month;


-- =========================================