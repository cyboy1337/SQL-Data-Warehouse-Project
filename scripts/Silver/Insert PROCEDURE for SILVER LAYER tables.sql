/*
===============================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
===============================================================================
Script Purpose:
    This stored procedure performs the ETL (Extract, Transform, Load) process to
    populate the 'silver' schema tables from the 'bronze' schema.
    Actions Performed:
        - Truncates Silver tables.
        - Inserts transformed and cleansed data from Bronze into Silver tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC Silver.load_silver;
===============================================================================
*/

exec silver.load_silver;

create or alter procedure silver.load_silver as
Declare @silver_layer_start_time DATETIME, @silver_layer_end_time DATETIME;
set @silver_layer_start_time = GETDATE();
BEGIN
	Declare @start_time DATETIME, @end_time DATETIME;
	BEGIN TRY
		PRINT '===============================================';
		print 'Loading Silver Layer';
		PRINT '===============================================';

		print '-----------------------------------------------';
		print 'Loading CRM Tables'
		print '-----------------------------------------------';

		set @start_time = GETDATE();
		print '>> Truncating Table: silver.crm_cust_info';
		TRUNCATE TABLE silver.crm_cust_info;

		print '>> Inserting Data Into: silver.crm_cust_info';
		insert into silver.crm_cust_info (
			cst_id,
			cst_key,
			cst_firstname,
			cst_lastname,
			cst_marital_status,
			cst_gndr,
			cst_create_date)

		select 
		cst_id,
		cst_key,
		trim(cst_firstname) as cst_firstname,
		trim(cst_lastname) as cst_lastname,
		CASE when upper(cst_marital_status) = 'M' then 'Married'
			 when upper(cst_marital_status) = 'S' then 'Single'
			 else 'Unknown' 
		END as cst_marital_status,
		CASE when upper(cst_gndr) = 'M' then 'Male'
			 when upper(cst_gndr) = 'F' then 'Female'
			 else 'Unknown' 
		END as cst_gndr,
		cst_create_date
		from (
			select *, row_number() over(partition by cst_id order by cst_create_date desc) as rn
			from bronze.crm_cust_info
			where cst_id is not null
		)t 
		where rn = 1;

		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @start_time = GETDATE();
		print '>> Truncating Table: silver.crm_prd_info';
		TRUNCATE TABLE silver.crm_prd_info;

		print '>> Inserting Data Into: silver.crm_prd_info';
		insert into silver.crm_prd_info(
			prd_id,
			cat_id,
			prd_key,
			prd_nm,
			prd_cost,
			prd_line,
			prd_start_dt,
			prd_end_dt)

		select 
		prd_id,
		replace(substring(prd_key,1,5),'-','_') as cat_id,
		substring(prd_key,7,len(prd_key)) as prd_key,
		prd_nm,
		coalesce(prd_cost,0) as prd_cost,
		CASE when upper(prd_line) = 'M' then 'Mountain'
			 when upper(prd_line) = 'R' then 'Road'
			 when upper(prd_line) = 'S' then 'Other Sales'
			 when upper(prd_line) = 'T' then 'Touring'
			 else 'Unknown'
		END as prd_line,
		cast(prd_start_dt as DATE) as prd_start_dt,
		cast(lead(prd_start_dt) over (partition by prd_key order by prd_start_dt) - 1 as DATE) as prd_end_dt
		from bronze.crm_prd_info;

		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @start_time = GETDATE();
		print '>> Truncating Table: silver.crm_sales_details';
		TRUNCATE TABLE silver.crm_sales_details;

		print '>> Inserting Data Into: silver.crm_sales_details';

		INSERT INTO silver.crm_sales_details(
			sls_order,
			sls_prd_key,
			sls_cust_id,
			sls_order_dt,
			sls_ship_dt,
			sls_due_dt,
			sls_quantity,
			sls_price,
			sls_sales)

		select sls_order,
		sls_prd_key,
		sls_cust_id,
		CASE when sls_order_dt = 0 or len(sls_order_dt) != 8 then NULL
			 else cast(cast(sls_order_dt as varchar)as date)
		END as sls_order_dt,
		CASE when sls_ship_dt = 0 or len(sls_ship_dt) != 8 then NULL
			 else cast(cast(sls_ship_dt as varchar)as date)
		END as sls_ship_dt,
		CASE when sls_due_dt = 0 or len(sls_due_dt) != 8 then NULL
			 else cast(cast(sls_due_dt as varchar)as date)
		END as sls_due_dt,
		CASE when sls_sales is null or sls_sales <= 0 or sls_sales != abs(sls_price) * sls_quantity then abs(sls_price) * sls_quantity
			 else sls_sales
		END as sls_sales,
		sls_quantity,
		CASE when sls_price is null or sls_price <= 0 
			 then sls_sales / nullif(sls_quantity,0)
			 else sls_price
		END as sls_price
		from bronze.crm_sales_details;

		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		print '-----------------------------------------------';
		print 'Loading ERP Tables'
		print '-----------------------------------------------';

		set @start_time = GETDATE();
		print '>> Truncating Table: silver.erp_cust_az12';
		TRUNCATE TABLE silver.erp_cust_az12;

		print '>> Inserting Data Into: silver.erp_cust_az12';

		insert into silver.erp_cust_az12(
			cid,
			bdate,
			gen)

		select 
		CASE when CID like 'NAS%' then SUBSTRING(CID,4,len(CID))
			 else CID
		END as cid,
		CASE when BDATE > getdate() then NULL
			 else BDATE
		END as bdate,
		CASE when upper(gen) IN ('M','Male') then 'Male'
			 when upper(gen) IN ('F', 'Female') then 'Female'
			 else 'Unknown'
		END as gen
		from bronze.erp_cust_az12;

		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @start_time = GETDATE();
		print '>> Truncating Table: silver.erp_loc_a101';
		TRUNCATE TABLE silver.erp_loc_a101;

		print '>> Inserting Data Into: silver.erp_loc_a101';

		insert into silver.erp_loc_a101(
			cid,
			cntry)

		select 
		replace(cid,'-','') as cid,
		CASE when trim(cntry) in ('US','USA') then 'United States'
			 when trim(cntry) = 'DE' then 'Germany'
			 when trim(cntry) = '' or cntry is null then 'Unknown'
			 else trim(cntry)
		END as cntry
		from bronze.erp_loc_a101;

		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @end_time = GETDATE();

		print '>> Truncating Table: silver.erp_px_cat_g1v2';
		TRUNCATE TABLE silver.erp_px_cat_g1v2;

		print '>> Inserting Data Into: silver.erp_px_cat_g1v2';

		insert into silver.erp_px_cat_g1v2(
			id,
			cat,
			subcat,
			maintenance)

		select 
		id,
		cat,
		subcat,
		maintenance
		from bronze.erp_px_cat_g1v2;

		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

	END TRY
	BEGIN CATCH
		print '=========================================='
		print 'ERROR OCCURED DURING LOADING SILVER LAYER'
		print 'Error Message' + error_message();
		print 'Error Message' + cast(error_number() as VARCHAR);
		print '=========================================='
	END CATCH

END
set @silver_layer_end_time = GETDATE();
PRINT '===============================================';
PRINT '>> Load Duration of Silver Layer is ' + cast(datediff(second, @silver_layer_start_time, @silver_layer_end_time) as nvarchar) + ' Seconds';
PRINT '===============================================';
