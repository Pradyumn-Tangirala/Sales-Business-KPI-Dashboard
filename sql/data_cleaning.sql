-- data_cleaning.sql
-- Business Logic: Cleans the raw data into a structured view for analysis.
-- Standardizes text fields, handles potential nulls, and ensures proper data typing.

DROP VIEW IF EXISTS cleaned_sales_data;

CREATE VIEW cleaned_sales_data AS
SELECT
    TRIM(Order_ID) AS Order_ID,
    CAST(Date AS DATE) AS Order_Date,
    COALESCE(TRIM(Customer_Name), 'Unknown') AS Customer_Name,
    UPPER(TRIM(Region)) AS Region,
    TRIM(Category) AS Category,
    COALESCE(Quantity, 0) AS Quantity,
    COALESCE(Unit_Price, 0.00) AS Unit_Price,
    COALESCE(Cost, 0.00) AS Cost,
    COALESCE(Profit, 0.00) AS Profit,
    -- Optional validation metric to ensure profit aligns with (Price - Cost) * Quantity
    (COALESCE(Unit_Price, 0.00) - COALESCE(Cost, 0.00)) * COALESCE(Quantity, 0) AS Calculated_Profit
FROM raw_sales_data
WHERE Order_ID IS NOT NULL;
