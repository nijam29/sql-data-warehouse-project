/*
=================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
==============================================================================
Script Purpose: 
  This Stored Procedure Loads data into the 'bronze' schema from external files.
  It perform the following actons:
   - Truncates the bronze tables from before loading data.
   - use the 'BULK INSERT' command to load data from csv files to bronze tables.
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
 DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME
 BEGIN TRY
    SET @batch_start_time = GETDATE();
    PRINT '====================================';
	PRINT 'LOADING BRONZE LAYER';
	PRINT '====================================';
	PRINT '------------------------------------';
	PRINT 'Loading CRM Tables';
	PRINT '------------------------------------';
	SET @start_time = GETDATE();
	TRUNCATE TABLE bronze.crm_cust_info;

	BULK INSERT bronze.crm_cust_info
	FROM 'C:\Users\nijam\OneDrive\Documents\dwh_project\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR = ',',
	 TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
	PRINT '------------------------------------------------';

	SET @start_time = GETDATE();
	TRUNCATE TABLE bronze.crm_prd_info;

	BULK INSERT bronze.crm_prd_info
	FROM 'C:\Users\nijam\OneDrive\Documents\dwh_project\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR = ',',
	 TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
	PRINT '------------------------------------------------';

	SET @start_time = GETDATE();
	TRUNCATE TABLE bronze.crm_sales_details;

	BULK INSERT bronze.crm_sales_details
	FROM 'C:\Users\nijam\OneDrive\Documents\dwh_project\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR = ',',
	 TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
	PRINT '------------------------------------------------';

	PRINT '------------------------------------';
	PRINT 'Loading CRM Tables';
	PRINT '------------------------------------';

	SET @start_time = GETDATE();
	TRUNCATE TABLE bronze.erp_cust_az12;

	BULK INSERT bronze.erp_cust_az12
	FROM 'C:\Users\nijam\OneDrive\Documents\dwh_project\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\cust_az12.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR = ',',
	 TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
	PRINT '------------------------------------------------';

	SET @start_time = GETDATE();
	TRUNCATE TABLE bronze.erp_loc_a101;

	BULK INSERT bronze.erp_loc_a101
	FROM 'C:\Users\nijam\OneDrive\Documents\dwh_project\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\loc_a101.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR = ',',
	 TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
	PRINT '------------------------------------------------';

	SET @start_time = GETDATE();
	TRUNCATE TABLE bronze.erp_px_cat_g1v2;

	BULK INSERT bronze.erp_px_cat_g1v2
	FROM 'C:\Users\nijam\OneDrive\Documents\dwh_project\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\px_cat_g1v2.csv'
	WITH(
	 FIRSTROW = 2,
	 FIELDTERMINATOR = ',',
	 TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
	PRINT '------------------------------------------------';
	SET @batch_end_time = GETDATE();
	PRINT '-------------------------------------------------;'
	PRINT 'LOADING BRONZE LAYER IS COMPLETED';
	PRINT '>> TOTAL LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
	PRINT '------------------------------------------------';
	END TRY
		BEGIN CATCH
		 PRINT '==========================================';
		 PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
		 PRINT 'ERROR MESSAGE' + ERROR_MESSAGE();
		 PRINT 'ERROR MESSAGE' + CAST(ERROR_NUMBER() AS NVARCHAR);
		 PRINT 'ERROR MESSAGE' + CAST(ERROR_STATE() AS NVARCHAR);
		 PRINT '==========================================';
		END CATCH
END

EXEC bronze.load_bronze;
