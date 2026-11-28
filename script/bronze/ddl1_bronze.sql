
-- ============================================================
-- Stored Procedure: Load_Bronze
-- Description:
--   Loads raw data from CRM and ERP source CSV files
--   into the Bronze Layer tables.
--
-- Process:
--   1. Truncate existing table data.
--   2. Bulk insert data from CSV files.
--   3. Measure and print individual table load duration.
--   4. Display total Bronze Layer loading duration.
--   5. Handle errors using TRY...CATCH.
-- ============================================================



CREATE OR ALTER PROCEDURE bronze.Load_Bronze
AS
BEGIN
    DECLARE
        @Start_time DATETIME,
        @End_Time DATETIME,
        @Batch_start_time DATETIME,
        @Batch_end_time DATETIME;

    BEGIN TRY

        SET @Batch_start_time = GETDATE();

        PRINT('===================================');
        PRINT('Bronze Layer Loading');
        PRINT('===================================');
        PRINT('-----------------------------------');
        PRINT('Bronze CRM Loading');
        PRINT('-----------------------------------');

        SET @Start_time = GETDATE();

        PRINT('>> Truncate Table : bronze.crm_cust_info');

        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT('Insert Data Into : bronze.crm_cust_info');

        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\LOQ\Downloads\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FirstRow = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @End_Time = GETDATE();

        PRINT 'Load Duration : ' +
            CAST(DATEDIFF(SECOND, @Start_time, @End_Time) AS NVARCHAR) +
            ' Second';

        PRINT('-------------------------------');


        SET @Start_time = GETDATE();

        PRINT('>> Truncate Table : bronze.crm_prd_info');

        TRUNCATE TABLE [bronze].[crm_prd_info];

        PRINT('Insert Data Into : bronze.crm_prd_info');

        BULK INSERT [bronze].[crm_prd_info]
        FROM 'C:\Users\LOQ\Downloads\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FirstRow = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @End_Time = GETDATE();

        PRINT 'Load Duration ; ' +
            CAST(DATEDIFF(SECOND, @Start_time, @End_Time) AS NVARCHAR) +
            ' Second';

        PRINT('-------------------------------');


        SET @Start_time = GETDATE();

        PRINT('>> Truncate Table : bronze.crm_sales_details');

        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT('Insert Data Into : bronze.crm_sales_details');

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\LOQ\Downloads\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FirstRow = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @End_Time = GETDATE();

        PRINT 'Load Duration : ' +
            CAST(DATEDIFF(SECOND, @Start_time, @End_Time) AS NVARCHAR) +
            ' Second';

        PRINT('-------------------------------');


        PRINT('===================================');
        PRINT('Bronze Layer Loading');
        PRINT('===================================');
        PRINT('-----------------------------------');
        PRINT('Bronze ERP Loading');
        PRINT('-----------------------------------');


        SET @Start_time = GETDATE();

        PRINT('>> Truncate Table : bronze.erp_CUST_AZ12');

        TRUNCATE TABLE [bronze].[erp_CUST_AZ12];

        PRINT('Insert Data Into : bronze.erp_CUST_AZ12');

        BULK INSERT [bronze].[erp_CUST_AZ12]
        FROM 'C:\Users\LOQ\Downloads\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FirstRow = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @End_Time = GETDATE();

        PRINT 'Load Duration : ' +
            CAST(DATEDIFF(SECOND, @Start_time, @End_Time) AS NVARCHAR) +
            ' Second';

        PRINT('-------------------------------');


        SET @Start_time = GETDATE();

        PRINT('>> Truncate Table : bronze.erp_LOC_A101');

        TRUNCATE TABLE [bronze].[erp_LOC_A101];

        PRINT('Insert Data Into : bronze.erp_LOC_A101');

        BULK INSERT [bronze].[erp_LOC_A101]
        FROM 'C:\Users\LOQ\Downloads\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
        WITH (
            FirstRow = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @End_Time = GETDATE();

        PRINT 'Load Duration : ' +
            CAST(DATEDIFF(SECOND, @Start_time, @End_Time) AS NVARCHAR) +
            ' Second';

        PRINT('-------------------------------');


        SET @Start_time = GETDATE();

        PRINT('>> Truncate Table : bronze.erp_PX_CAT_G1V2');

        TRUNCATE TABLE [bronze].[erp_PX_CAT_G1V2];

        PRINT('Insert Data Into : bronze.erp_PX_CAT_G1V2');

        BULK INSERT [bronze].[erp_PX_CAT_G1V2]
        FROM 'C:\Users\LOQ\Downloads\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FirstRow = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @End_Time = GETDATE();

        PRINT 'Load Duration : ' +
            CAST(DATEDIFF(SECOND, @Start_time, @End_Time) AS NVARCHAR) +
            ' Second';

        PRINT('-------------------------------');


        SET @Batch_end_time = GETDATE();

        PRINT '================================';

        PRINT 'Loading Bronze Layer Is Completed';

        PRINT 'Total Load Duration : ' +
            CAST(DATEDIFF(SECOND, @Batch_start_time, @Batch_end_time) AS NVARCHAR) +
            ' Second';

        PRINT '================================';

    END TRY

    BEGIN CATCH

        PRINT '=======================================';
        PRINT 'Error Occured During Loading Bronze Layer';

        PRINT 'Error Message ' +
            CAST(ERROR_NUMBER() AS NVARCHAR);

        PRINT 'Error Message ' +
            CAST(ERROR_STATE() AS NVARCHAR);

        PRINT 'Error Message ' +
            ERROR_MESSAGE();

        PRINT('=======================================');

    END CATCH

END;


