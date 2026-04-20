-- =======================================================================
-- Project: Sales Performance Dashboard - Data Modeling & ETL
-- =======================================================================

-- 1. Create Fact and Dimension Tables (Star Schema)
CREATE TABLE Dim_Customers (
    Customer_ID VARCHAR(50) PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Registration_Date DATE
);

CREATE TABLE Dim_Products (
    Product_ID VARCHAR(50) PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2)
);

CREATE TABLE Fact_Sales (
    Order_ID VARCHAR(50) PRIMARY KEY,
    Order_Date DATE,
    Customer_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Region VARCHAR(50),
    Quantity INT,
    Discount_Applied DECIMAL(4,2),
    Total_Revenue DECIMAL(10,2),
    Total_Cost DECIMAL(10,2),
    Profit DECIMAL(10,2),
    FOREIGN KEY (Customer_ID) REFERENCES Dim_Customers(Customer_ID),
    FOREIGN KEY (Product_ID) REFERENCES Dim_Products(Product_ID)
);

-- 2. Data Cleaning & Transformation Views for Power BI
CREATE VIEW vw_Cleaned_Sales AS
SELECT 
    fs.Order_ID,
    fs.Order_Date,
    dc.Segment AS Customer_Segment,
    dp.Category AS Product_Category,
    dp.Product_Name,
    fs.Region,
    fs.Quantity,
    fs.Total_Revenue,
    fs.Profit,
    (fs.Profit / fs.Total_Revenue) * 100 AS Profit_Margin_Pct
FROM Fact_Sales fs
LEFT JOIN Dim_Customers dc ON fs.Customer_ID = dc.Customer_ID
LEFT JOIN Dim_Products dp ON fs.Product_ID = dp.Product_ID
WHERE fs.Total_Revenue > 0;

-- 3. Monthly Aggregation for Fast Dashboard Loading
CREATE VIEW vw_Monthly_Performance AS
SELECT 
    DATE_TRUNC('month', Order_Date) AS Sales_Month,
    Region,
    SUM(Total_Revenue) AS Monthly_Revenue,
    SUM(Profit) AS Monthly_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM Fact_Sales
GROUP BY DATE_TRUNC('month', Order_Date), Region;
