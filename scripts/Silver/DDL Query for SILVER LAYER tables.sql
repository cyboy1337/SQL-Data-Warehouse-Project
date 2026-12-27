/*
===============================================================================
DDL Script: Create Silver Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'silver' schema, dropping existing tables
    if they already exist.
      Run this script to re-define the DDL structure of 'silver' Tables
===============================================================================
*/

if object_id('silver.crm_cust_info','U') IS NOT NULL
	drop table silver.crm_cust_info;
create table silver.crm_cust_info (
cst_id INT,
cst_key varchar(50),
cst_firstname varchar(50),
cst_lastname varchar(50),
cst_marital_status varchar(50),
cst_gndr varchar(10),
cst_create_date date,
dwh_create_date datetime2 default getdate()
);

if object_id('silver.crm_prd_info','U') IS NOT NULL
	drop table silver.crm_prd_info;
create table silver.crm_prd_info(
prd_id INT,
cat_id varchar(50),
prd_key varchar(50),
prd_nm varchar(100),
prd_cost INT,
prd_line varchar(50),
prd_start_dt date,
prd_end_dt date,
dwh_create_date datetime2 default getdate()
);

if object_id('silver.crm_sales_details','U') IS NOT NULL
	drop table silver.crm_sales_details;
create table silver.crm_sales_details(
sls_order varchar(50),
sls_prd_key varchar(50),
sls_cust_id INT,
sls_order_dt DATE,
sls_ship_dt DATE, 
sls_due_dt DATE,
sls_sales INT,
sls_quantity INT,
sls_price INT,
dwh_create_date datetime2 default getdate()
);

if object_id('silver.erp_cust_az12','U') IS NOT NULL
	drop table silver.erp_cust_az12;
create table silver.erp_cust_az12(
CID varchar(50),
BDATE date,
GEN varchar(20),
dwh_create_date datetime2 default getdate()
);

if object_id('silver.erp_loc_a101','U') IS NOT NULL
	drop table silver.erp_loc_a101;
create table silver.erp_loc_a101(
CID varchar(50),
CNTRY varchar(50),
dwh_create_date datetime2 default getdate()
);

if object_id('silver.erp_px_cat_g1v2','U') IS NOT NULL
	drop table silver.erp_px_cat_g1v2;
create table silver.erp_px_cat_g1v2(
ID varchar(50),
CAT varchar(50),
SUBCAT varchar(50),
MAINTENANCE varchar(50),
dwh_create_date datetime2 default getdate()
);
