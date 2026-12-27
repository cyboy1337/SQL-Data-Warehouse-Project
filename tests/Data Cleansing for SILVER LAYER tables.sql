==================
--Data quality check for "crm_cust_info" Table
==================

select top 1000 *
from bronze.crm_cust_info;

exec sp_help 'bronze.crm_cust_info';


--Check for NULLS and duplicates for Primary key (crm_cust_info)
select cst_id,count(*)
from bronze.crm_cust_info
group By cst_id
having count(*) > 1 or cst_id is null;


--Check unwanted spaces (crm_cust_info)
select cst_id ,cst_firstname
from bronze.crm_cust_info
where cst_firstname != trim(cst_firstname);

select cst_id ,cst_lastname
from bronze.crm_cust_info
where cst_firstname != trim(cst_lastname);

select cst_id ,cst_marital_status
from bronze.crm_cust_info
where cst_firstname != trim(cst_marital_status);

select cst_id ,cst_gndr
from bronze.crm_cust_info
where cst_firstname != trim(cst_gndr);


-- Data Standardization and Consistency (crm_cust_info)
select distinct cst_marital_status
from bronze.crm_cust_info;

select distinct cst_gndr
from bronze.crm_cust_info;


==================
--Data quality check for "crm_prd_info" Table
==================
select top 1000 *
from bronze.crm_prd_info;

exec sp_help 'bronze.crm_prd_info';


--Check for NULLS and duplicates for Primary key (crm_prd_info)
select prd_id, count(*)
from bronze.crm_prd_info
group by prd_id
having count(*) > 1 or prd_id is null;


--Check unwanted spaces (crm_prd_info)
select prd_id, prd_nm
from bronze.crm_prd_info
where prd_nm != trim(prd_nm);


--Check for NULLS or negative numbers
select prd_id, prd_cost
from bronze.crm_prd_info
where prd_cost IS null or prd_cost < 0;


-- Data Standardization and Consistency (crm_prd_info)
select distinct prd_line
from bronze.crm_prd_info;


--Check invalid date orders
select * 
from bronze.crm_prd_info
where prd_end_dt < prd_start_dt


==================
--Data quality check for "crm_sales_details" Table
==================

select top 50000 *
from bronze.crm_sales_details;

exec sp_help 'bronze.crm_sales_details';


--Check unwanted spaces (crm_sales_details)

select * from bronze.crm_sales_details
where sls_order != trim (sls_order);

select * from bronze.crm_sales_details
where sls_prd_key != trim (sls_prd_key);


--Check invalid dates (crm_sales_details)

select sls_order_dt
from bronze.crm_sales_details
where sls_order_dt <= 0 or len(sls_order_dt) != 8;

select * 
from bronze.crm_sales_details
where sls_order_dt > sls_ship_dt or sls_order_dt > sls_due_dt or sls_ship_dt > sls_due_dt;


--Check invalid sales, quantity and price
select sls_sales, sls_quantity, sls_price
from bronze.crm_sales_details
where sls_price * sls_quantity != sls_sales
or sls_sales <= 0 or sls_sales is null 
or sls_quantity <= 0 or sls_quantity is null
or sls_price <= 0 or sls_price is null


==================
--Data quality check for "erp_cust_az12" Table
==================


select top 1000 *
from bronze.erp_cust_az12

exec sp_help 'bronze.erp_cust_az12'

--Check for NULLS and duplicates for Primary key (erp_cust_az12)
select CID, count(*) from bronze.erp_cust_az12
group by CID
having count(*) > 1 or CID is null;


--Check for future Bdates (erp_cust_az12)
select * from  bronze.erp_cust_az12
where BDATE > getdate();


-- Data Standardization and Consistency (erp_cust_az12)
select distinct gen
from bronze.erp_cust_az12;


==================
--Data quality check for "erp_loc_a101" Table
==================


select top 1000 *
from bronze.erp_loc_a101;

exec sp_help 'bronze.erp_loc_a101';


--Check for NULLS and duplicates for Primary key (erp_loc_a101)
select cid, count(*) from bronze.erp_loc_a101
group by cid
having count(*) > 1 or cid is null;


--Check for invalid country names
select distinct cntry
from bronze.erp_loc_a101;



==================
--Data quality check for "px_cat_g1v2" Table
==================


select top 1000 *
from bronze.erp_px_cat_g1v2;

exec sp_help 'bronze.erp_px_cat_g1v2';


--Check for NULLS and duplicates for Primary key (erp_px_cat_g1v2)
select id, count(*)
from bronze.erp_px_cat_g1v2
group by id
having count(*) > 1 or id is null


--Check unwanted spaces
select * from bronze.erp_px_cat_g1v2
where id != trim(id) or cat != trim(cat) or SUBCAT != trim(SUBCAT) or maintenance != trim(maintenance);


-- Data Standardization and Consistency (erp_px_cat_g1v2)
select distinct cat, subcat, maintenance 
from bronze.erp_px_cat_g1v2


-- Data cleansing

select 
id,
cat,
subcat,
maintenance
from bronze.erp_px_cat_g1v2