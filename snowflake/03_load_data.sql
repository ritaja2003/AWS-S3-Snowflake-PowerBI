-- Step 8: load the file from S3 into the raw table.
-- Run all of it. Safe to run again: Snowflake remembers which files it
-- has loaded and skips them, so rows aren't added twice.

USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE SCHEMA SUPERSTORE_DB.RAW;

-- 1. The stage is Snowflake's window into the S3 folder: it combines the
--    location, the connection (step 7) and the file format (step 6).
CREATE STAGE IF NOT EXISTS S3_STAGE
    URL = 's3://superstore-sales-4827-sg/superstore/'
    STORAGE_INTEGRATION = S3_CONNECT
    FILE_FORMAT = CSV_FORMAT;

-- 2. Look through the window: should list superstore.csv, about 2.2 MB.
LIST @S3_STAGE;

-- 3. Copy the file into the table. Stops with an error if any row is bad,
--    so we never end up with half a load.
COPY INTO ORDERS
    FROM @S3_STAGE
    FILES = ('superstore.csv')
    ON_ERROR = 'ABORT_STATEMENT';

-- 4. Check nothing was lost. Expected:
--    ROWS_LOADED 9994, ORDERS 5009, CUSTOMERS 793,
--    TOTAL_SALES 2297200.8603, TOTAL_PROFIT 286397.0217, TOTAL_QUANTITY 37873
SELECT
    COUNT(*)                                   AS ROWS_LOADED,
    COUNT(DISTINCT ORDER_ID)                   AS ORDERS,
    COUNT(DISTINCT CUSTOMER_ID)                AS CUSTOMERS,
    SUM(TO_DECIMAL(SALES, 14, 4))              AS TOTAL_SALES,
    SUM(TO_DECIMAL(PROFIT, 14, 4))             AS TOTAL_PROFIT,
    SUM(TO_NUMBER(QUANTITY))                   AS TOTAL_QUANTITY
FROM ORDERS;

-- 5. A first look at the data.
SELECT * FROM ORDERS LIMIT 10;
