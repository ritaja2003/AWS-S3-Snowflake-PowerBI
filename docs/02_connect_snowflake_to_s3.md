# Guide 2: Let Snowflake read the bucket

Covers step 7 of the [plan](project_plan.md). In the video, this is 10:04 to 15:52.

## How it works

The bucket is private, so Snowflake needs permission to read it. Instead of sharing a password or access key:

1. AWS gets a **role** that may only read our `superstore` folder.
2. Snowflake gets a **storage integration** that says "use that role".
3. The role is told to trust only **our** Snowflake connection.

**Keep private:** the role ARN contains your AWS account ID. Paste it into Snowflake only, not into chat or GitHub.

## A. Create the permission in AWS

1. Search for **IAM** and open it. Click **Policies**, then **Create policy**.
2. Choose **JSON** and replace everything with [snowflake_read_policy.json](../aws/snowflake_read_policy.json).
3. Click **Next**, name it `superstore-read-only` and click **Create policy**.

## B. Create the role in AWS

1. In IAM, click **Roles**, then **Create role**.
2. Choose **AWS account**, then **This account**.
3. Tick **Require external ID** and enter `0000`. This is temporary.
4. Leave **Require MFA** unticked, because Snowflake can't use MFA. Click **Next**.
5. Find and tick `superstore-read-only`, then click **Next**.
6. Name it `snowflake-s3-access-role` and click **Create role**.
7. Open the role and copy its **ARN**.

## C. Create the connection in Snowflake

1. Copy [02_storage_integration.sql](../snowflake/02_storage_integration.sql) into a new SQL file.
2. Replace `<PASTE_ROLE_ARN_HERE>` with the role ARN, keeping the quote marks.
3. Run `USE ROLE` and part 1, then part 2, one at a time.
4. From the result of part 2, keep `STORAGE_AWS_IAM_USER_ARN` and `STORAGE_AWS_EXTERNAL_ID` ready to copy.

## D. Make the role trust Snowflake

1. Back in AWS, open `snowflake-s3-access-role` and its **Trust relationships** tab.
2. Click **Edit trust policy** and replace everything with [snowflake_trust_policy.json](../aws/snowflake_trust_policy.json).
3. Replace the two placeholders with the two values from Snowflake, then click **Update policy**.

## E. Test it

Wait a minute, then run part 3 of the SQL. The result should report success for reading the file. If it says access is denied, wait another minute and try again before changing anything.

If the error names a different role from the one you set up, Snowflake has the wrong role ARN. Fix it with the `ALTER` line in the SQL file, which keeps the external ID, so the trust policy doesn't need changing.
