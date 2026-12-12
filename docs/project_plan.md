# Project plan

We follow [AWS S3 to Snowflake ETL Pipeline (Full Tutorial)](https://www.youtube.com/watch?v=VL6XbZeJzK8) by Richard Quainoo, using the [Superstore dataset](dataset.md) instead of the video's supermarket data.

## Steps

| Step | What happens | Where | Video |
|---|---|---|---|
| 4 | Create the AWS and Snowflake accounts | Browser | 0:22 |
| 5 | Create the S3 bucket and upload the file | AWS | Covered in a separate video; the bucket is shown at 10:25 |
| 6 | Create the database, raw schema, raw table and file format | Snowflake | 8:27 |
| 7 | Let Snowflake read the bucket: IAM role, storage integration, trust policy | AWS and Snowflake | 10:04 |
| 8 | Create the stage and load the data with `COPY INTO` | Snowflake | 15:52 |
| 9 | Build the clean analytics table | Snowflake | 17:51 |
| 10 | Connect Power BI and build the dashboard | Power BI | 22:05 |
| 11 | Check totals from start to finish and tidy up | Everywhere | Not in the video |

## Names we'll use

| Thing | Video | Ours |
|---|---|---|
| Snowflake region | Cape Town | Singapore, `ap-southeast-1` |
| S3 bucket region | Not shown | Mumbai, `ap-south-1` |
| S3 folder | sales imported data | `superstore/` |
| Database | second DB | `SUPERSTORE_DB` |
| Raw schema and table | raw data folder, raw data | `RAW.ORDERS` |
| Clean schema and table | analytics folder, analytics | `ANALYTICS.ORDERS` |
| File format | my CSV format | `CSV_FORMAT` |
| Storage integration | S3 connect | `S3_CONNECT` |
| Stage | AWS file folder | `S3_STAGE` |
| Warehouse | `COMPUTE_WH` | `COMPUTE_WH` |

## Where we do something different, and why

| Video | Ours | Why |
|---|---|---|
| File format sets the comma and header only | Also sets the text encoding and quote marks | Our file is Windows-1252, and some product names contain commas |
| Transformation renames columns | Also fixes dates, postal codes and extra spaces | Our data has [known problems](dataset.md#problems-in-the-data-and-how-well-handle-them) |
| Adds total revenue = price × quantity | Adds profit margin and days to ship | Our `Sales` column is already the line total |
| Previews the data to check it | Also compares row counts and totals | Shows that nothing was lost |
| Leaves the dashboard up to you | Dashboard answers questions we choose first | Gives the project a clear purpose |

For S3 access, our role can only read the one folder it needs.
