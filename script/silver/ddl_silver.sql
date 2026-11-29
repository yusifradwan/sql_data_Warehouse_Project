
-- ============================================================
-- Script: Create silver Layer Tables
-- Description:
--   Drops existing silver Layer tables if they exist,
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
IF OBJECT_ID('silver.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE silver.crm_cust_info;

-- Create CRM Customer Information Table
CREATE TABLE silver.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marital_status  NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATE,
    dwh_create_date   DATETIME2 DEFAULT GETDATE()
);


-- ------------------------------------------------------------
-- 2. CRM Product Information
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('silver.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE silver.crm_prd_info;

-- Create CRM Product Information Table
CREATE TABLE silver.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     NVARCHAR(50),
    prd_line     NVARCHAR(50),
    prd_start_dt DATE,
    prd_end_dt   DATE,
    dwh_create_date   DATETIME2 DEFAULT GETDATE()
);


-- ------------------------------------------------------------
-- 3. CRM Sales Details
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('silver.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE silver.crm_sales_details;

-- Create CRM Sales Details Table
CREATE TABLE silver.crm_sales_details (
    sls_ord_num  VARCHAR(50),
    sls_prd_key  VARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt DATE,
    sls_ship_dt  DATE,
    sls_due_dt   DATE,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT,
    dwh_create_date   DATETIME2 DEFAULT GETDATE()
);


-- ============================================================
-- ERP SOURCE TABLES
-- ============================================================

-- ------------------------------------------------------------
-- 4. ERP Customer Data
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('silver.erp_CUST_AZ12', 'U') IS NOT NULL
    DROP TABLE silver.erp_CUST_AZ12;

-- Create ERP Customer Data Table
CREATE TABLE silver.erp_CUST_AZ12 (
    CID   NVARCHAR(50),
    BDATE DATE,
    GEN   NVARCHAR(50),
    dwh_create_date   DATETIME2 DEFAULT GETDATE()
);


-- ------------------------------------------------------------
-- 5. ERP Location Data
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('silver.erp_LOC_A101', 'U') IS NOT NULL
    DROP TABLE silver.erp_LOC_A101;

-- Create ERP Location Data Table
CREATE TABLE silver.erp_LOC_A101 (
    CID   NVARCHAR(50),
    CNTRY NVARCHAR(50),
    dwh_create_date   DATETIME2 DEFAULT GETDATE()
);


-- ------------------------------------------------------------
-- 6. ERP Product Category Data
-- ------------------------------------------------------------

-- Drop the table if it already exists
IF OBJECT_ID('silver.erp_PX_CAT_G1V2', 'U') IS NOT NULL
    DROP TABLE silver.erp_PX_CAT_G1V2;

-- Create ERP Product Category Data Table
CREATE TABLE silver.erp_PX_CAT_G1V2 (
    ID          VARCHAR(50),
    CAT         VARCHAR(50),
    SUBCAT      VARCHAR(50),
    MAINTENANCE VARCHAR(10),
    dwh_create_date   DATETIME2 DEFAULT GETDATE()
);
