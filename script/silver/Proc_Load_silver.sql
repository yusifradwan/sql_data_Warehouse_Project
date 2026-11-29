
create or alter  procedure silver.Load_Silver AS
Begin
BEGIN TRY
    BEGIN TRANSACTION;

    /* ============================================
       1. CRM CUSTOMER DETAILS
    ============================================ */

    PRINT '>> Truncating Table: silver.crm_cust_info';
    TRUNCATE TABLE silver.crm_cust_info;

    PRINT '>> Inserting Data Into: silver.crm_cust_info';

    INSERT INTO silver.crm_cust_info (
        cst_id,
        cst_key,
        cst_firstname,
        cst_lastname,
        cst_marital_status,
        cst_gndr,
        cst_create_date
    )
    SELECT
        cst_id,
        cst_key,
        TRIM(cst_firstname),
        TRIM(cst_lastname),

        CASE
            WHEN UPPER(TRIM(cst_marital_status)) = 'S' THEN 'Single'
            WHEN UPPER(TRIM(cst_marital_status)) = 'M' THEN 'Married'
            ELSE 'n/a'
        END,

        CASE
            WHEN UPPER(TRIM(cst_gndr)) = 'F' THEN 'Female'
            WHEN UPPER(TRIM(cst_gndr)) = 'M' THEN 'Male'
            ELSE 'n/a'
        END,

        cst_create_date

    FROM (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY cst_id
                ORDER BY cst_create_date DESC
            ) AS flag_last
        FROM bronze.crm_cust_info
        WHERE cst_id IS NOT NULL
    ) t
    WHERE flag_last = 1;


    /* ============================================
       2. CRM PRODUCT DETAILS
    ============================================ */

    PRINT '>> Truncating Table: silver.crm_prd_info';
    TRUNCATE TABLE silver.crm_prd_info;

    PRINT '>> Inserting Data Into: silver.crm_prd_info';

    ;WITH ProductData AS (
        SELECT
            prd_id,
            prd_key,
            prd_nm,
            prd_cost,
            prd_line,

            TRY_CONVERT(
                DATE,
                CONVERT(VARCHAR(8), prd_start_dt),
                112
            ) AS prd_start_date

        FROM bronze.crm_prd_info
    )

    INSERT INTO silver.crm_prd_info (
        prd_id,
        cat_id,
        prd_key,
        prd_nm,
        prd_cost,
        prd_line,
        prd_start_dt,
        prd_end_dt
    )

    SELECT
        prd_id,

        REPLACE(
            SUBSTRING(prd_key, 1, 5),
            '-', '_'
        ) AS cat_id,

        SUBSTRING(
            prd_key, 7, LEN(prd_key)
        ) AS prd_key,

        prd_nm,

        ISNULL(prd_cost, 0) AS prd_cost,

        CASE
            WHEN UPPER(TRIM(prd_line)) = 'M' THEN 'Mountain'
            WHEN UPPER(TRIM(prd_line)) = 'R' THEN 'Road'
            WHEN UPPER(TRIM(prd_line)) = 'S' THEN 'Other Sales'
            WHEN UPPER(TRIM(prd_line)) = 'T' THEN 'Touring'
            ELSE 'n/a'
        END AS prd_line,

        prd_start_date,

        DATEADD(
            DAY,
            -1,
            LEAD(prd_start_date) OVER (
                PARTITION BY prd_key
                ORDER BY prd_start_date
            )
        ) AS prd_end_dt

    FROM ProductData;


    /* ============================================
       3. CRM SALES DETAILS
    ============================================ */

    PRINT '>> Truncating Table: silver.crm_sales_details';
    TRUNCATE TABLE silver.crm_sales_details;

    PRINT '>> Inserting Data Into: silver.crm_sales_details';

    INSERT INTO silver.crm_sales_details (
        sls_ord_num,
        sls_prd_key,
        sls_cust_id,
        sls_order_dt,
        sls_ship_dt,
        sls_due_dt,
        sls_sales,
        sls_quantity,
        sls_price
    )

    SELECT
        TRIM(bs.sls_ord_num),
        TRIM(bs.sls_prd_key),
        bs.sls_cust_id,

        -- Convert dates from YYYYMMDD to DATE
        CASE
            WHEN bs.sls_order_dt <= 0
              OR LEN(CONVERT(VARCHAR(8), bs.sls_order_dt)) != 8
            THEN NULL
            ELSE TRY_CONVERT(
                DATE,
                CONVERT(VARCHAR(8), bs.sls_order_dt),
                112
            )
        END,

        CASE
            WHEN bs.sls_ship_dt <= 0
              OR LEN(CONVERT(VARCHAR(8), bs.sls_ship_dt)) != 8
            THEN NULL
            ELSE TRY_CONVERT(
                DATE,
                CONVERT(VARCHAR(8), bs.sls_ship_dt),
                112
            )
        END,

        CASE
            WHEN bs.sls_due_dt <= 0
              OR LEN(CONVERT(VARCHAR(8), bs.sls_due_dt)) != 8
            THEN NULL
            ELSE TRY_CONVERT(
                DATE,
                CONVERT(VARCHAR(8), bs.sls_due_dt),
                112
            )
        END,

        -- Correct Sales
        calc.corrected_sales,

        bs.sls_quantity,

        -- Correct Price using corrected sales
        CASE
            WHEN bs.sls_price IS NULL OR bs.sls_price <= 0
            THEN calc.corrected_sales / NULLIF(bs.sls_quantity, 0)
            ELSE bs.sls_price
        END AS sls_price

    FROM bronze.crm_sales_details bs

    CROSS APPLY (
        SELECT
            CASE
                WHEN bs.sls_sales IS NULL
                  OR bs.sls_sales <= 0
                  OR (
                      bs.sls_price IS NOT NULL
                      AND bs.sls_sales <> bs.sls_quantity * ABS(bs.sls_price)
                  )
                THEN bs.sls_quantity * ABS(bs.sls_price)
                ELSE bs.sls_sales
            END AS corrected_sales
    ) calc;


    /* ============================================
       4. ERP CUSTOMER DETAILS
    ============================================ */

    PRINT '>> Truncating Table: silver.erp_CUST_AZ12';
    TRUNCATE TABLE silver.erp_CUST_AZ12;

    PRINT '>> Inserting Data Into: silver.erp_CUST_AZ12';

    INSERT INTO silver.erp_CUST_AZ12 (
        CID,
        BDATE,
        GEN
    )

    SELECT
        CASE
            WHEN CID LIKE 'NAS%'
            THEN SUBSTRING(CID, 4, LEN(CID))
            ELSE CID
        END AS CID,

        CASE
            WHEN BDATE > GETDATE() THEN NULL
            ELSE BDATE
        END AS BDATE,

        CASE
            WHEN UPPER(TRIM(GEN)) IN ('F', 'FEMALE') THEN 'Female'
            WHEN UPPER(TRIM(GEN)) IN ('M', 'MALE') THEN 'Male'
            ELSE 'n/a'
        END AS GEN

    FROM bronze.erp_CUST_AZ12;


    /* ============================================
       5. ERP CUSTOMER LOCATION
    ============================================ */

    PRINT '>> Truncating Table: silver.erp_LOC_A101';
    TRUNCATE TABLE silver.erp_LOC_A101;

    PRINT '>> Inserting Data Into: silver.erp_LOC_A101';

    INSERT INTO silver.erp_LOC_A101 (
        CID,
        CNTRY
    )

    SELECT
        REPLACE(CID, '-', '') AS CID,

        CASE
            WHEN UPPER(TRIM(CNTRY)) IN ('US', 'USA', 'UNITED STATES')
            THEN 'United States'

            WHEN UPPER(TRIM(CNTRY)) = 'DE'
            THEN 'Germany'

            WHEN CNTRY IS NULL OR TRIM(CNTRY) = ''
            THEN 'n/a'

            ELSE TRIM(CNTRY)
        END AS CNTRY

    FROM bronze.erp_LOC_A101;


    /* ============================================
       6. ERP PRODUCT CATEGORY
    ============================================ */

    PRINT '>> Truncating Table: silver.erp_PX_CAT_G1V2';
    TRUNCATE TABLE silver.erp_PX_CAT_G1V2;

    PRINT '>> Inserting Data Into: silver.erp_PX_CAT_G1V2';

    INSERT INTO silver.erp_PX_CAT_G1V2 (
        ID,
        CAT,
        SUBCAT,
        MAINTENANCE
    )

    SELECT
        ID,
        CAT,
        SUBCAT,
        MAINTENANCE

    FROM bronze.erp_PX_CAT_G1V2;


    COMMIT TRANSACTION;

    PRINT '>> Silver Layer Loaded Successfully';

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT '>> ERROR OCCURRED';
    PRINT ERROR_MESSAGE();

    THROW;

END CATCH;
END
