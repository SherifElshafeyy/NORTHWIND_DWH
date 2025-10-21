# Northwind Data Warehouse (DWH) Project

## Overview

This project implements a comprehensive **Data Warehouse solution** for the Northwind Trading Company, transforming operational data into a dimensional model optimized for business intelligence and analytics. The solution includes ETL processes, dimensional modeling, and Power BI dashboards for sales and purchasing analytics.

## Project Architecture

The Northwind DWH follows a **3-layer architecture**:
- **Staging Layer**: Raw data extraction and temporary storage
- **Dimensional Layer**: Galaxy schema with fact and dimension tables
- **Presentation Layer**: Power BI dashboards and reports

## Project Structure

```
Northwind_DWH/
├── datasets/                    # Source data files (CSV format)
├── Sql Queries/                # Database scripts for DWH implementation
├── Informatica_Files/          # ETL mappings and workflows
├── Images/                     # Data models and dashboard screenshots
├── nortwhind_dwh_dashboard.pbix  # Power BI dashboard file
└── 104_datetable_source.csv   # Date dimension source data
```

## Architecture Overview

![Northwind DWH Full Architecture](Images/Northwind_DWH_Full_Diagram.png)

*Complete Data Warehouse Architecture - From Source to Analytics*

## Data Sources

The project transforms data from the original Northwind OLTP system into a dimensional data warehouse:

![Northwind OLTP Diagram](Images/Northwind_oltp_diagram.png)

*Original Northwind OLTP Database Structure*

The project uses **20 source tables** from the Northwind OLTP system:

### Core Business Entities
- **Customers** (`customer.csv`) - Customer information and contact details
- **Employees** (`employees.csv`) - Employee data with privileges
- **Suppliers** (`suppliers.csv`) - Supplier information
- **Products** (`products.csv`) - Product catalog with pricing
- **Shippers** (`shippers.csv`) - Shipping company details

### Transaction Data
- **Orders** (`orders.csv`) - Sales order headers
- **Order Details** (`order_details.csv`) - Sales order line items
- **Purchase Orders** (`purchase_orders.csv`) - Purchase order headers
- **Purchase Order Details** (`purchase_order_details.csv`) - Purchase order line items
- **Inventory Transactions** (`inventory_transactions.csv`) - Stock movements

### Supporting Tables
- **Invoices** (`invoices.csv`) - Invoice information
- **Privileges** (`privileges.csv`) - Employee privilege definitions
- **Employee Privileges** (`employee_privileges.csv`) - Employee-privilege mappings
- **Status Tables** - Various status lookup tables
- **Sales Reports** (`sales_reports.csv`) - Predefined report configurations

## Data Warehouse Schema

The Northwind DWH follows a **3-layer architecture**:
- **Staging Layer**: Raw data extraction and temporary storage
- **Dimensional Layer**: Galaxy schema with fact and dimension tables
- **Presentation Layer**: Power BI dashboards and reports

### Conceptual Design

![Northwind DWH Conceptual Model](Images/Northwind_DWH_Conceptual_Model.png)

*High-level business entities and relationships*

### Staging Layer
The staging layer contains **20 staging tables** that mirror the source structure:
- `staging_customers`, `staging_employees`, `staging_products`
- `staging_orders`, `staging_order_details`
- `staging_purchase_orders`, `staging_purchase_order_details`
- `staging_inventory_transactions`, `staging_invoices`
- And supporting staging tables for lookups and status

### Logical Design

![Northwind DWH Logical Model](Images/Northwind_DWH_Logical_Model.png)

*Detailed entity-relationship diagram with business rules*

### Dimensional Layer (Galaxy Schema)

#### Dimension Tables
1. **Dim_Customers** - Customer dimension with SCD Type 2 support
2. **Dim_Employees** - Employee dimension with privilege information
3. **Dim_Products** - Product dimension with SCD Type 2 support
4. **Dim_Suppliers** - Supplier dimension
5. **Dim_Shippers** - Shipper dimension
6. **Dim_Date** - Date dimension (2000-2030)

#### Fact Tables
1. **Fact_Orders** - Sales fact table
   - Measures: quantity, unit_price, gross_price, discount, net_price, shipping_fee, taxes, total_order_price
   - Foreign Keys: customer_key, product_key, employee_key, shipper_key, order_date_key, shipped_date_key, paid_date_key

2. **Fact_Purchase_Orders** - Purchasing fact table
   - Measures: quantity, unit_cost, shipping_fee, taxes, gross_price, total_purchase_price
   - Foreign Keys: supplier_key, product_key, employee_created_key, employee_approved_key, creation_date_key, approved_date_key, received_date_key

### Physical Design

![Northwind DWH Physical Model](Images/Northwind_DWH_Pysical_Model.png)

*Database implementation design with indexes and constraints*

## ETL Implementation

### ETL Process Design

The ETL processes are implemented using **Informatica PowerCenter** with comprehensive mappings and workflows for all dimension and fact tables.

#### Sales Fact ETL Process

![Informatica Sales Fact Mapping](Images/Northwind_DWH_Informatica_Mapping_Fact_Sales.png)

*Sales Fact Table ETL Process*

#### Purchase Order Fact ETL Process

![Informatica Purchase Fact Mapping](Images/Northwind_DWH_Informatica_Mapping_Fact_Purchasing.png)

*Purchase Order Fact Table ETL Process*

### SQL Scripts
The project includes comprehensive SQL scripts for database setup:

1. **`01_Staging_Layer_Create.sql`** - Creates all staging tables
2. **`02_Staging_Layer_Truncate.sql`** - Truncates staging tables for refresh
3. **`03_Staging_Layer_Drop.sql`** - Drops staging tables
4. **`04_Test_staging_data.sql`** - Validates staging data
5. **`05_Dim_Creation.sql`** - Creates dimension tables
6. **`06_Fact_Orders.sql`** - Creates sales fact table
7. **`07_Fact_Purchase_Orders.sql`** - Creates purchase order fact table

## Business Intelligence & Analytics

### Power BI Dashboard
The project includes a comprehensive **Power BI dashboard** (`nortwhind_dwh_dashboard.pbix`) with:

#### Dashboard Design
![Power BI Design](Images/Norhwind_DWH_Powerbi_Design.png)

*Power BI Dashboard Layout and Design*

#### Sales Dashboard
![Sales Dashboard](Images/Northwind_DWH_Powerbi_Sales_Dashboard.png)

*Sales Performance Analytics Dashboard*

#### Purchasing Dashboard
![Purchasing Dashboard](Images/Northwind_DWH_Powerbi_Purchasing_Dashboard.png)

*Purchase Order and Supplier Analytics Dashboard*

#### Dashboard Features
- Sales performance metrics
- Customer analysis
- Product performance
- Geographic sales distribution
- Time-based sales trends
- Purchase order analytics
- Supplier performance
- Cost analysis
- Inventory management insights

## Key Features

### Data Quality & Governance
- **Staging layer** for data validation and cleansing
- **SCD Type 2** implementation for historical tracking
- **Referential integrity** with foreign key constraints
- **Data type consistency** across all layers

### Performance Optimization
- **Galaxy schema** design for optimal query performance
- **Surrogate keys** for dimension tables
- **Indexed foreign keys** for fast joins
- **Partitioned date dimension** for time-based queries

### Business Value
- **360-degree view** of customers, products, and suppliers
- **Historical analysis** capabilities with SCD implementation
- **Real-time dashboards** for operational insights
- **Scalable architecture** for future growth

## Technology Stack

- **Database**: Oracle Database
- **ETL Tool**: Informatica PowerCenter
- **BI Tool**: Microsoft Power BI
- **Data Format**: CSV files
- **Architecture**: 3-layer DWH (Staging → Dimensional → Presentation)

## Getting Started

### Prerequisites
- Oracle Database instance
- Informatica PowerCenter (for ETL)
- Microsoft Power BI Desktop (for dashboards)

### Setup Instructions
1. **Database Setup**: Run SQL scripts in order (01 → 07)
2. **ETL Configuration**: Import Informatica mappings and workflows
3. **Data Loading**: Execute ETL workflows to populate DWH
4. **Dashboard Setup**: Open Power BI file and refresh data connections

## Data Volume
- **Date Dimension**: 11,315 records (2000-2030)
- **Customer Data**: ~500 customers
- **Product Catalog**: ~100 products
- **Sales Orders**: ~50 orders with line items
- **Purchase Orders**: ~50 purchase orders with details

## Future Enhancements
- Real-time data integration
- Additional fact tables (inventory, financial)
- Advanced analytics with machine learning
- Mobile dashboard optimization
- Data lineage documentation

---

**Project Status**: ✅ Complete  
**Last Updated**: 2025  
**Version**: 1.0