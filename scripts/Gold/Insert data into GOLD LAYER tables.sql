/*
===============================================================================
DDL Script: Create Gold Layer Tables
===============================================================================
Script Purpose:
    This script creates Tables for the Gold layer in the data warehouse.
    The Gold layer represents the final dimension and fact tables (Star Schema)

    Each Table performs transformations and combines data from the Silver layer
    to produce a clean, enriched, and business-ready dataset.

Usage:
    - These Tables can be queried directly for analytics and reporting.
===============================================================================
*/

print '-----------------------------------------------';
print '>> CREATING dim_customers TABLE'
print '-----------------------------------------------';
SELECT
	row_number() over(order by ci.cst_id) as cust_key,		-- Surrogate key
	ci.cst_id as customer_id,
	ci.cst_key as customer_number,
	ci.cst_firstname as first_name,
	ci.cst_lastname as last_name,
	ci.cst_marital_status as marital_status,
	CASE when ci.cst_gndr != 'Unknown' then ci.cst_gndr		-- CRM table is the master for gender info
		 else coalesce(ca.gen,'Unknown')
	END as gender,
	loc.cntry as country,
	ca.bdate as birthdate,
	ci.cst_create_date as create_date
INTO gold.dim_customers
FROM silver.crm_cust_info as ci
LEFT JOIN silver.erp_cust_az12 as ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 as loc
ON ci.cst_key = loc.cid;

print '-----------------------------------------------';
print '>> CREATING dim_products TABLE'
print '-----------------------------------------------';

SELECT 
	row_number() over(order by prd.prd_start_dt,prd.prd_key) as prd_key,		-- Surrogate key
	prd.prd_id as product_id,
	prd.prd_key as product_key,
	prd.prd_nm as name,
	prd.cat_id as category_id,
	cat.cat as category,
	cat.subcat as sub_category,
	cat.maintenance,
	prd.prd_cost as cost,
	prd.prd_line as product_line,
	prd.prd_start_dt as start_date,
	prd.prd_end_dt as end_date
INTO gold.dim_products
FROM silver.crm_prd_info as prd
LEFT JOIN silver.erp_px_cat_g1v2 as cat
ON prd.cat_id = cat.id;

print '-----------------------------------------------';
print '>> CREATING fact_sales TABLE'
print '-----------------------------------------------';

SELECT 
	sls_order as order_number,
	pr.prd_key,
	cu.cust_key,
	sls_order_dt as order_date,
	sls_ship_dt as ship_date,
	sls_due_dt as due_date,
	sls_price as price,
	sls_quantity as quantity,
	sls_sales as sales_amount
INTO gold.fact_sales
FROM silver.crm_sales_details as sd
LEFT JOIN gold.dim_products as pr
ON sd.sls_prd_key = pr.product_key
LEFT JOIN gold.dim_customers as cu
ON sd.sls_cust_id = cu.customer_id;



-- Foreign Key Integrity (Dimensions)
select * 
from gold.fact_sales as sl
left join gold.dim_products as prd
on sl.prd_key = prd.prd_key
left join gold.dim_customers as cu
on sl.cust_key = cu.cust_key
where prd.prd_key is null or cu.cust_key is null;




