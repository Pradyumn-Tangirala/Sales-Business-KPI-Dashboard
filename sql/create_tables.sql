-- create_tables.sql
-- Business Logic: Creates the main sales data table to hold raw data imported from CSV.
-- Drops the table if it already exists to allow for a clean initialization.

DROP TABLE IF EXISTS raw_sales_data;

CREATE TABLE raw_sales_data (
    Order_ID VARCHAR(50) PRIMARY KEY,
    Date DATE,
    Customer_Name VARCHAR(100),
    Region VARCHAR(50),
    Category VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(10, 2),
    Cost DECIMAL(10, 2),
    Profit DECIMAL(10, 2)
);
