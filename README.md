# 📊 Sales Performance Dashboard - End-to-End BI Project

## 📌 Project Overview
This repository contains an end-to-end Business Intelligence project designed to analyze corporate sales performance, track profitability, and identify key regional trends. Raw data was modeled and transformed using **SQL**, and an interactive dashboard was developed using **Power BI** to support data-driven decision-making.

## 🏗️ Architecture & Tech Stack
- **Data Generation:** CSV dataset of mocked 1,000+ transactional records
- **Database / ETL:** SQL (Data cleaning, schema creation, materialized views)
- **Data Modeling:** Power BI (Star Schema implementation: 1 Fact Table, multiple Dimension Tables)
- **Analytics & BI:** Power BI & DAX (Time-intelligence calculations, KPIs, dynamic filtering)

## 📂 Repository Structure
- `sales_mock_data.csv` - The raw transactional dataset.
- `1_Database_Setup_and_Views.sql` - SQL scripts used to create the database schema, clean data, and generate optimized views.
- `2_PowerBI_DAX_Measures.dax` - Documentation of the DAX formulas used for custom KPIs (YoY growth, Profit Margins, etc.).

## 📈 Key Insights Generated
1. **Revenue Trends:** Identified seasonal peaks in Q4, driving a significant portion of annual revenue.
2. **Profitability:** Highlighted that while the 'Electronics' category drives the highest total revenue, 'Accessories' yield the highest profit margins.
3. **Regional Performance:** Filtered dynamic performance showing 'North America' as the leading region, while other sectors require targeted marketing interventions.

## 🚀 How to Replicate
1. Clone this repository.
2. Import the `sales_mock_data.csv` into your SQL environment or directly into Power BI.
3. Run the SQL scripts to build the materialized views if using a relational database backend.
4. Apply the documented DAX measures to build out the visual KPIs.
