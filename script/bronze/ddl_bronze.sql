
-- ============================================================
-- Script: Create Bronze Layer Tables
-- Description:
--   Drops existing Bronze Layer tables if they exist,
--   then recreates them with the required structure.
--
-- Source Systems:
--   1. CRM
--   2. ERP
-- ============================================================


-- ============================================================
-- CRM SOURCE TABLES
-- ============================================================

-- ------------------------------------------------------------
-- 1. CRM Customer Information
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_cust_info;

-- Create CRM Customer Information Table
CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marital_status  NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATE
);


-- ------------------------------------------------------------
-- 2. CRM Product Information
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info;

-- Create CRM Product Information Table
CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     NVARCHAR(50),
    prd_line     NVARCHAR(50),
    prd_start_dt DATE,
    prd_end_dt   DATE
);


-- ------------------------------------------------------------
-- 3. CRM Sales Details
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE bronze.crm_sales_details;

-- Create CRM Sales Details Table
CREATE TABLE bronze.crm_sales_details (
    sls_ord_num  VARCHAR(50),
    sls_prd_key  VARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);


-- ============================================================
-- ERP SOURCE TABLES
-- ============================================================

-- ------------------------------------------------------------
-- 4. ERP Customer Data
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('bronze.erp_CUST_AZ12', 'U') IS NOT NULL
    DROP TABLE bronze.erp_CUST_AZ12;

-- Create ERP Customer Data Table
CREATE TABLE bronze.erp_CUST_AZ12 (
    CID   NVARCHAR(50),
    BDATE DATE,
    GEN   NVARCHAR(50)
);


-- ------------------------------------------------------------
-- 5. ERP Location Data
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('bronze.erp_LOC_A101', 'U') IS NOT NULL
    DROP TABLE bronze.erp_LOC_A101;

-- Create ERP Location Data Table
CREATE TABLE bronze.erp_LOC_A101 (
    CID   NVARCHAR(50),
    CNTRY NVARCHAR(50)
);


-- ------------------------------------------------------------
-- 6. ERP Product Category Data
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('bronze.erp_PX_CAT_G1V2', 'U') IS NOT NULL
    DROP TABLE bronze.erp_PX_CAT_G1V2;

-- Create ERP Product Category Data Table
CREATE TABLE bronze.erp_PX_CAT_G1V2 (
    ID          VARCHAR(50),
    CAT         VARCHAR(50),
    SUBCAT      VARCHAR(50),
    MAINTENANCE VARCHAR(10)
);
