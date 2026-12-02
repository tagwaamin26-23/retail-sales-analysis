-- =========================================
-- Retail Sales Analysis
-- File: 03_product_analysis.sql
-- Purpose: Product Performance Analysis
-- Database: retail_sales
-- =========================================

USE retail_sales;


-- 1. Product Sales and Profit Analysis
-- =========================================
-- Calculate total revenue, total profit,
-- units sold, and average profit per record
-- for each product.

SELECT
    Product,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    SUM(Units_Sold) AS Total_Units_Sold,
    AVG(Profit) AS Average_Profit

FROM retail_sales_cleaned

WHERE Product <> 'Unknown'

GROUP BY Product

ORDER BY Total_Profit DESC;


-- 2. Product Profit Margin Analysis
-- =========================================
-- Calculate the profit margin for each product.
-- Products are ranked by profit margin.

SELECT
    Product,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,

    ROUND(
        SUM(Profit) / NULLIF(SUM(Revenue), 0) * 100,
        2
    ) AS Profit_Margin_Percentage

FROM retail_sales_cleaned

WHERE Product <> 'Unknown'

GROUP BY Product

ORDER BY Profit_Margin_Percentage DESC;


-- 3. Product Ranking by Total Profit
-- =========================================
-- Rank products based on their total profit
-- using the ROW_NUMBER() window function.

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


-- 4. Top 3 Products by Profit in Each Region
-- =========================================
-- Calculate total profit for each product
-- within each region, then rank products
-- separately inside every region.
-- Exclude unknown regions and products.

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


-- =========================================