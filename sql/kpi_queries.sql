-- kpi_queries.sql
-- Business Logic: Extracts top-level Business KPIs to be displayed on the dashboard.
-- Metrics include Total Revenue, Total Profit, Profit Margin, Total Orders, and Average Order Value (AOV).

SELECT 
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Unit_Price * Quantity) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    -- Profit Margin = (Total Profit / Total Revenue) * 100
    ROUND((SUM(Profit) / NULLIF(SUM(Unit_Price * Quantity), 0)) * 100, 2) AS Profit_Margin_Percent,
    -- Average Order Value (AOV) = Total Revenue / Total Orders
    ROUND(SUM(Unit_Price * Quantity) / COUNT(DISTINCT Order_ID), 2) AS Average_Order_Value
FROM cleaned_sales_data;
