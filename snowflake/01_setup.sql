-- Step 6: create the database, raw table and file format.
-- Run the statements from top to bottom. Safe to run more than once.

USE ROLE ACCOUNTADMIN;      -- needed later, when we connect to S3
USE WAREHOUSE COMPUTE_WH;   -- the computer that runs our queries

-- 1. The database holds the whole project.
CREATE DATABASE IF NOT EXISTS SUPERSTORE_DB;

-- 2. A schema is like a folder. RAW holds the data exactly as it arrived.
CREATE SCHEMA IF NOT EXISTS SUPERSTORE_DB.RAW;

-- 3. The raw table: same 21 columns, in the same order as the file.
--    Everything is text for now, so nothing is changed or lost while loading.
--    We convert dates and numbers in step 9.
CREATE TABLE IF NOT EXISTS SUPERSTORE_DB.RAW.ORDERS (
    ROW_ID         VARCHAR,
    ORDER_ID       VARCHAR,
    ORDER_DATE     VARCHAR,
    SHIP_DATE      VARCHAR,
    SHIP_MODE      VARCHAR,
    CUSTOMER_ID    VARCHAR,
    CUSTOMER_NAME  VARCHAR,
    SEGMENT        VARCHAR,
    COUNTRY        VARCHAR,
    CITY           VARCHAR,
    STATE          VARCHAR,
    POSTAL_CODE    VARCHAR,
    REGION         VARCHAR,
    PRODUCT_ID     VARCHAR,
    CATEGORY       VARCHAR,
    SUB_CATEGORY   VARCHAR,
    PRODUCT_NAME   VARCHAR,
    SALES          VARCHAR,
    QUANTITY       VARCHAR,
    DISCOUNT       VARCHAR,
    PROFIT         VARCHAR
);

-- 4. The file format tells Snowflake how to read the CSV.
CREATE FILE FORMAT IF NOT EXISTS SUPERSTORE_DB.RAW.CSV_FORMAT
    TYPE = 'CSV'
    FIELD_DELIMITER = ','
    SKIP_HEADER = 1                       -- the first row is column names
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'    -- some product names contain commas
    ENCODING = 'WINDOWS1252';             -- keeps accented letters correct

-- 5. Check: this should return no rows yet, with 21 column headings.
SELECT * FROM SUPERSTORE_DB.RAW.ORDERS;
