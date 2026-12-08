/*
=========================================================
Purpose:
=========================================================
Inspect sample records from the Bronze CRM and ERP tables in the
DataWarehouse database. Use this script to understand the available
columns, example values, and possible key fields before cleaning,
transforming, or joining the data.

=========================================================
How to use:
=========================================================
1. Connect to SQL Server and make sure the DataWarehouse database is available.
2. Run one query at a time, or run the whole script to inspect all listed tables.
3. Compare key columns across tables to investigate possible relationships.
4. Treat the results as sample records. TOP (1000) without ORDER BY does not
   guarantee the same rows on every run.

This is a read-only exploration script. It does not modify database data.
*/

USE DataWarehouse;
GO

-- CRM: customer records
SELECT TOP (1000)
    cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_material_status,
    cst_gndr,
    csr_create_date
FROM bronze.crm_cust_info;

-- CRM: product records
SELECT TOP (1000)
    prd_id,
    prd_key,
    prd_nm,
    prd_cst,
    prd_line,
    prd_start_dt,
    prd_end_dt
FROM bronze.crm_prd_info;

-- CRM: sales records
SELECT TOP (1000)
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
FROM bronze.crm_sales_details;

-- ERP: customer birth date and gender
SELECT TOP (1000)
    cid,
    bdate,
    gen
FROM bronze.erp_cust_az12;

-- ERP: customer location
SELECT TOP (1000)
    cid,
    cntry
FROM bronze.erp_loc_a101;

-- ERP: product category details
SELECT TOP (1000)
    id,
    cat,
    subcat,
    maintenance
FROM bronze.erp_px_cat_g1v2;
