-- regional_analysis.sql
-- Business Logic: Analyzes performance by region to identify underperforming areas (e.g., South)
-- and high-growth areas. Calculates revenue, profit, and order volume by region.

SELECT 
    Region,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Units_Sold,
    SUM(Unit_Price * Quantity) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / NULLIF(SUM(Unit_Price * Quantity), 0)) * 100, 2) AS Profit_Margin_Percent,
    ROUND(SUM(Unit_Price * Quantity) / COUNT(DISTINCT Order_ID), 2) AS Average_Order_Value
FROM cleaned_sales_data
GROUP BY Region
ORDER BY Total_Revenue DESC;
