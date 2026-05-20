-- product_analysis.sql
-- Business Logic: Determines which product categories drive the most revenue and profit.
-- Helps in understanding product performance and guiding inventory focus.

SELECT 
    Category,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Units_Sold,
    SUM(Unit_Price * Quantity) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / NULLIF(SUM(Unit_Price * Quantity), 0)) * 100, 2) AS Profit_Margin_Percent
FROM cleaned_sales_data
GROUP BY Category
ORDER BY Total_Profit DESC;
