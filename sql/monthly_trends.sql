-- monthly_trends.sql
-- Business Logic: Tracks month-over-month trends for revenue and profit.
-- Critical for identifying seasonality, especially the expected Q4 sales spike.

SELECT 
    EXTRACT(YEAR FROM Order_Date) AS Sales_Year,
    EXTRACT(MONTH FROM Order_Date) AS Sales_Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Unit_Price * Quantity) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM cleaned_sales_data
GROUP BY 
    EXTRACT(YEAR FROM Order_Date),
    EXTRACT(MONTH FROM Order_Date)
ORDER BY 
    Sales_Year ASC, 
    Sales_Month ASC;
