/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;

Note:
    The BULK INSERT paths point to 'C:\sql\dwh_project\01_datasets\'.
    Change them to the folder where you saved the datasets.
===============================================================================
*/

EXEC Bronze.load_bronze;

create or alter procedure bronze.load_bronze as
Declare @bronze_layer_start_time DATETIME, @bronze_layer_end_time DATETIME;
set @bronze_layer_start_time = GETDATE();
BEGIN
	Declare @start_time DATETIME, @end_time DATETIME;
	BEGIN TRY
		PRINT '===============================================';
		print 'Loading Bronze Layer';
		PRINT '===============================================';

		print '-----------------------------------------------';
		print 'Loading CRM Tables'
		print '-----------------------------------------------';

		set @start_time = GETDATE();
		print '>> Truncating Table: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;

		print '>> Inserting Data Into: bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'E:\Projects\Data Warehousing\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @start_time = GETDATE();
		print '>> Truncating Table: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;

		print '>> Inserting Data Into: bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'E:\Projects\Data Warehousing\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @start_time = GETDATE();
		print '>> Truncating Table: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;

		print '>> Inserting Data Into: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'E:\Projects\Data Warehousing\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		print '-----------------------------------------------';
		print 'Loading ERP Tables'
		print '-----------------------------------------------';

		set @start_time = GETDATE();
		print '>> Truncating Table: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;

		print '>> Inserting Data Into: bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'E:\Projects\Data Warehousing\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @start_time = GETDATE();
		print '>> Truncating Table: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;

		print '>> Inserting Data Into: bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'E:\Projects\Data Warehousing\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

		set @start_time = GETDATE();
		print '>> Truncating Table: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		print '>> Inserting Data Into: bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'E:\Projects\Data Warehousing\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();
		PRINT '>> Load Duration ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' Seconds';
		PRINT '-----------------------'

	END TRY
	BEGIN CATCH
		print '=========================================='
		print 'ERROR OCCURED DURING LOADING BRONZE LAYER'
		print 'Error Message' + error_message();
		print 'Error Message' + cast(error_number() as VARCHAR);
		print '=========================================='
	END CATCH
END
set @bronze_layer_end_time = GETDATE();
PRINT '===============================================';
PRINT '>> Load Duration of Bronze Layer is ' + cast(datediff(second, @bronze_layer_start_time, @bronze_layer_end_time) as nvarchar) + ' Seconds';
PRINT '===============================================';
