-- Step 7: connect Snowflake to the S3 bucket.
-- Follow docs/02_connect_snowflake_to_s3.md. Don't use "Run all" here:
-- part 3 only works after the AWS role has been updated.

USE ROLE ACCOUNTADMIN;

-- 1. Replace the placeholder with the role ARN from AWS, then run this.
--    Change it in Snowflake only. The ARN contains your AWS account ID.
--    OR REPLACE also fixes an earlier attempt that used another role.
--    Once part D is done, don't run this again: a new external ID would be
--    created and the AWS role would stop trusting Snowflake.
CREATE OR REPLACE STORAGE INTEGRATION S3_CONNECT
    TYPE = EXTERNAL_STAGE
    STORAGE_PROVIDER = 'S3'
    ENABLED = TRUE
    STORAGE_AWS_ROLE_ARN = '<PASTE_ROLE_ARN_HERE>'
    STORAGE_ALLOWED_LOCATIONS = ('s3://superstore-sales-4827-sg/superstore/');

-- If the test in part 3 names the wrong role, point the connection at the
-- right one. This keeps the external ID, so the AWS trust policy still works:
--   ALTER STORAGE INTEGRATION S3_CONNECT SET STORAGE_AWS_ROLE_ARN = '<ROLE_ARN>';

-- 2. Copy two values from this result into the AWS role:
--    STORAGE_AWS_IAM_USER_ARN and STORAGE_AWS_EXTERNAL_ID
DESC INTEGRATION S3_CONNECT;

-- 3. After updating the AWS role, test that Snowflake can read the file.
SELECT SYSTEM$VALIDATE_STORAGE_INTEGRATION(
    'S3_CONNECT',
    's3://superstore-sales-4827-sg/superstore/',
    'superstore.csv',
    'read'
);
