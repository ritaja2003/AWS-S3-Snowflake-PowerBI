-- Step 9: build the clean table that Power BI will use.
-- Run all of it. Safe to run again: it rebuilds the clean table from RAW,
-- and RAW is never changed.

USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;

-- 1. A separate schema for clean data, like the video's analytics folder.
CREATE SCHEMA IF NOT EXISTS SUPERSTORE_DB.ANALYTICS;

-- 2. Build the clean table from the raw one.
CREATE OR REPLACE TABLE SUPERSTORE_DB.ANALYTICS.ORDERS AS
SELECT
    TO_NUMBER(ROW_ID)                                   AS ROW_ID,
    ORDER_ID,
    TRY_TO_DATE(ORDER_DATE, 'MM/DD/YYYY')               AS ORDER_DATE,   -- text to real date
    TRY_TO_DATE(SHIP_DATE,  'MM/DD/YYYY')               AS SHIP_DATE,
    SHIP_MODE,
    CUSTOMER_ID,
    TRIM(CUSTOMER_NAME)                                 AS CUSTOMER_NAME,
    SEGMENT,
    COUNTRY,
    CITY,
    STATE,
    LPAD(TRIM(POSTAL_CODE), 5, '0')                     AS POSTAL_CODE,  -- 2109 becomes 02109
    REGION,
    PRODUCT_ID,
    CATEGORY,
    SUB_CATEGORY,
    TRIM(REPLACE(PRODUCT_NAME, CHR(160), ' '))          AS PRODUCT_NAME, -- hidden spaces fixed
    TRY_TO_DECIMAL(SALES, 12, 4)                        AS SALES,
    TRY_TO_NUMBER(QUANTITY)                             AS QUANTITY,
    TRY_TO_DECIMAL(DISCOUNT, 4, 2)                      AS DISCOUNT,     -- 0.2 means 20%
    TRY_TO_DECIMAL(PROFIT, 12, 4)                       AS PROFIT,

    -- New columns
    DATEDIFF('day',
        TRY_TO_DATE(ORDER_DATE, 'MM/DD/YYYY'),
        TRY_TO_DATE(SHIP_DATE,  'MM/DD/YYYY'))          AS DAYS_TO_SHIP,
    ROUND(TRY_TO_DECIMAL(PROFIT, 12, 4)
        / NULLIF(TRY_TO_DECIMAL(SALES, 12, 4), 0), 4)   AS PROFIT_MARGIN,
    TRY_TO_DECIMAL(PROFIT, 12, 4) < 0                   AS IS_LOSS,
    ROW_NUMBER() OVER (
        PARTITION BY ORDER_ID, ORDER_DATE, SHIP_DATE, SHIP_MODE, CUSTOMER_ID,
                     CITY, POSTAL_CODE, PRODUCT_ID, PRODUCT_NAME,
                     SALES, QUANTITY, DISCOUNT, PROFIT
        ORDER BY TO_NUMBER(ROW_ID)) > 1                 AS IS_DUPLICATE  -- marks row 3407
FROM SUPERSTORE_DB.RAW.ORDERS;

-- 3. Checks. Every value should match the "Expected" comment.
SELECT
    COUNT(*)                                       AS ROW_COUNT,         -- Expected 9994
    COUNT_IF(ORDER_DATE IS NULL OR SHIP_DATE IS NULL) AS BAD_DATES,      -- Expected 0
    COUNT_IF(SALES IS NULL OR QUANTITY IS NULL
             OR DISCOUNT IS NULL OR PROFIT IS NULL) AS BAD_NUMBERS,      -- Expected 0
    COUNT_IF(LENGTH(POSTAL_CODE) <> 5)             AS BAD_POSTAL_CODES,  -- Expected 0
    COUNT_IF(CONTAINS(PRODUCT_NAME, CHR(160)))     AS HIDDEN_SPACES,     -- Expected 0
    COUNT_IF(SHIP_DATE < ORDER_DATE)               AS SHIPPED_BEFORE_ORDER, -- Expected 0
    COUNT_IF(IS_DUPLICATE)                         AS DUPLICATES,        -- Expected 1
    COUNT_IF(IS_LOSS)                              AS LOSS_ROWS,         -- Expected 1871
    MIN(ORDER_DATE)                                AS FIRST_ORDER,       -- Expected 2014-01-03
    MAX(ORDER_DATE)                                AS LAST_ORDER,        -- Expected 2017-12-30
    SUM(SALES)                                     AS TOTAL_SALES,       -- Expected 2297200.8603
    SUM(PROFIT)                                    AS TOTAL_PROFIT       -- Expected 286397.0217
FROM SUPERSTORE_DB.ANALYTICS.ORDERS;

-- 4. A first look at the clean data.
SELECT * FROM SUPERSTORE_DB.ANALYTICS.ORDERS ORDER BY ROW_ID LIMIT 10;
