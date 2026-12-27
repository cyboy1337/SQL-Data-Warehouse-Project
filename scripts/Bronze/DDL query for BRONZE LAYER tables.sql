/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables
    if they already exist.
      Run this script to re-define the DDL structure of 'bronze' Tables
===============================================================================
*/

if object_id('bronze.crm_cust_info','U') IS NOT NULL
	drop table bronze.crm_cust_info;
create table bronze.crm_cust_info (
cst_id INT,
cst_key varchar(50),
cst_firstname varchar(50),
cst_lastname varchar(50),
cst_marital_status varchar(50),
cst_gndr varchar(10),
cst_create_date date
);

if object_id('bronze.crm_prd_info','U') IS NOT NULL
	drop table bronze.crm_prd_info;
create table bronze.crm_prd_info(
prd_id INT,
prd_key varchar(50),
prd_nm varchar(100),
prd_cost INT,
prd_line varchar(10),
prd_start_dt datetime,
prd_end_dt datetime
);

if object_id('bronze.crm_sales_details','U') IS NOT NULL
	drop table bronze.crm_sales_details;
create table bronze.crm_sales_details(
sls_order varchar(50),
sls_prd_key varchar(50),
sls_cust_id INT,
sls_order_dt INT,
sls_ship_dt INT, 
sls_due_dt INT,
sls_sales INT,
sls_quantity INT,
sls_price INT
);

if object_id('bronze.erp_cust_az12','U') IS NOT NULL
	drop table bronze.erp_cust_az12;
create table bronze.erp_cust_az12(
CID varchar(50),
BDATE date,
GEN varchar(20)
);

if object_id('bronze.erp_loc_a101','U') IS NOT NULL
	drop table bronze.erp_loc_a101;
create table bronze.erp_loc_a101(
CID varchar(50),
CNTRY varchar(50)
);

if object_id('bronze.erp_px_cat_g1v2','U') IS NOT NULL
	drop table bronze.erp_px_cat_g1v2;
create table bronze.erp_px_cat_g1v2(
ID varchar(50),
CAT varchar(50),
SUBCAT varchar(50),
MAINTENANCE varchar(50)
);
