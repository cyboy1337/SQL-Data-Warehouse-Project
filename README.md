# SQL - Data Warehouse Project
Building a modern Data warehouse with SQL Server, including ETL processes, data modeling and analytics.

# Project Guide

The project begins with raw source files containing the business data. I first designed a modern data warehouse architecture using three layers: Bronze, Silver and Gold.
I built ETL pipelines to ingest the source data into the Bronze layer, clean and transform it in the Silver layer, and prepare business-ready data in the Gold layer.
Once the data was processed through all three layers, I designed the data model using fact and dimension tables to support efficient querying and reporting.
Finally, I used SQL to perform business analysis, answer key business questions, and extract meaningful insights from the data.
This workflow demonstrates an end-to-end data warehousing solution, covering data ingestion, ETL development, data transformation, dimensional modeling and business analysis using SQL.


# Data Architecture

The data architecture for this project follows Medallion Architecture Bronze, Silver, and Gold layers:
- **Bronze Layer**: Stores raw data as-is from the source systems. Data is ingested from CSV Files into SQL Server Database.
- **Silver Layer**: This layer includes data cleansing, standardization, and normalization processes to prepare data for analysis.
- **Gold Layer**: Houses business-ready data modeled into a star schema required for reporting and analytics.

# Project Requirement

**Building the Data Warehouse (Data Engineering)**

**Objective**

Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

**Specifications**
  
- **Data Sources**: Import data from two source systems (ERP and CRM) provided as CSV files.
- **Data Quality**: Cleanse and resolve data quality issues prior to analysis.
- **Integration**: Combine both sources into a single, user-friendly data model designed for analytical queries.
- **Scope**: Historized data should preserved.
- **Documentation**: Provide clear documentation of the data model to support both business stakeholders and analytics teams.

# BI: Analytics & Reporting (Data Analysis)

**Objective**

Develop SQL-based analytics to deliver detailed insights into:

- **Customer Behavior**
- **Product Performance**
- **Sales Trends**

These insights empower stakeholders with key business metrics, enabling strategic decision-making.
