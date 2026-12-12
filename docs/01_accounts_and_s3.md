# Guide 1: Accounts and S3 upload

Covers steps 4 and 5 of the [plan](project_plan.md). Button names may differ slightly, because AWS and Snowflake change their pages from time to time.

**Never share or commit** passwords, AWS access keys or your 12-digit AWS account ID. We don't need access keys anywhere in this project.

## A. Pick one region

Choose one AWS region and use it for **both** S3 and Snowflake. Pick one close to you that appears in both lists. Using the same region keeps loading fast and avoids charges for moving data between regions.

You can't move a Snowflake account to another region later from its settings page, so check this before you sign up.

**In this project** Snowflake is in Singapore (`ap-southeast-1`) and the bucket is in Mumbai (`ap-south-1`). Snowflake can load from a bucket in another region; AWS may charge a small data transfer fee, which is tiny for a 2 MB file.

## B. AWS account

Skip this if you already have one.

1. Go to <https://aws.amazon.com> and create an account. AWS asks for a payment card.
2. Read the plan options on the sign-up page. If a free plan is offered, it is enough for this project.
3. Turn on multi-factor authentication (MFA) for the account.
4. Search for **Budgets** and create a small monthly budget with an email alert.

Our file is about 2 MB, so storing it costs next to nothing.

## C. Snowflake account

1. Go to <https://signup.snowflake.com> and start the free trial.
2. Edition: **Standard**, as in the video. Enterprise works too, and is what this project uses.
3. Cloud provider: **Amazon Web Services**.
4. Region: the one you picked in part A.
5. Open the activation email, then set your username and password.

The trial ends after a limited time. Note the end date, and start it when you're ready to carry on with the next steps.

## D. Create the S3 bucket

1. Sign in to AWS and select your region at the top right.
2. Search for **S3** and click **Create bucket**.
3. Bucket type: **General purpose**, if asked.
4. Bucket name: must be unique across all of AWS, in lowercase. For example `superstore-sales-` followed by a few random numbers.
5. Keep **Block all public access** switched **on**. Snowflake doesn't need the bucket to be public.
6. Leave everything else as it is and click **Create bucket**.

## E. Upload the file

1. Open the bucket and click **Create folder**. Name it `superstore` and create it.
2. Open the folder, then click **Upload** and **Add files**.
3. Choose `superstore.csv` from this project's `data` folder, then click **Upload**.

## Check

- [ ] The file's path is `superstore/superstore.csv`, not `superstore.csv.csv`
- [ ] Its size is about 2.2 MB
- [ ] The bucket's **Permissions** tab shows Block all public access: **On**
- [ ] S3 and Snowflake are in the same region

Write down your **bucket name** and **region** for the next step.
