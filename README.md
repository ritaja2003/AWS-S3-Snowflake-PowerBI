# AWS S3 → Snowflake → Power BI

A data pipeline that takes the Superstore sales file, stores it in Amazon S3, loads and cleans it in Snowflake, and shows the results in a Power BI dashboard.

```
superstore.csv  →  Amazon S3  →  Snowflake  →  Power BI
   (source)        (storage)     (load, clean)  (dashboard)
```

![Superstore Sales Dashboard](docs/dashboard.png)

## Key findings

- **Sales grew 51%** from $484K in 2014 to $733K in 2017, after a small dip in 2015.
- **Overall profit margin is 12.5%** ($286K profit on $2.30M sales).
- **Furniture barely breaks even** (2.5% margin), against about 17% for Technology and Office Supplies.
- **Tables, Bookcases and Supplies lose money.**
- **Heavy discounts drive the losses:** Machines, Tables and Bookcases average 18–25% discount and keep 2% or less as profit.
- **West is the strongest region**; Central has the lowest margin (7.9%).
- **Consumers bring in about half of all sales** (51%).

## How it works

| Stage | What happens | Files |
|---|---|---|
| Amazon S3 | The CSV is stored in a private bucket in Singapore | [guide](docs/01_accounts_and_s3.md) |
| AWS IAM | A read-only role lets Snowflake read one folder, with no passwords or keys | [policy](aws/snowflake_read_policy.json), [guide](docs/02_connect_snowflake_to_s3.md) |
| Snowflake: load | A storage integration and stage feed `COPY INTO` a raw table | [setup](snowflake/01_setup.sql), [connection](snowflake/02_storage_integration.sql), [load](snowflake/03_load_data.sql) |
| Snowflake: clean | Dates, numbers, postal codes and spaces are fixed in an analytics table, and new columns are added | [clean](snowflake/04_clean_data.sql) |
| Power BI | Imports the clean table; DAX measures drive the dashboard | [measures](powerbi/measures.dax), [guide](docs/03_power_bi.md) |

Row counts and totals were checked at every stage: 9,994 rows, $2,297,200.86 sales and $286,397.02 profit throughout.

## Folders

| Folder | What goes in it |
|---|---|
| `data/` | The Superstore file ([what's in it](docs/dataset.md)) |
| `aws/` | S3 bucket and access settings |
| `snowflake/` | SQL to load and clean the data |
| `powerbi/` | Dashboard design and measures |
| `docs/` | Notes and setup guides |

## Progress

- [x] Step 1: basic folders and README
- [x] Step 2: Git setup, with passwords and large files kept out
- [x] Step 3: add the Superstore file and look at the data
- [x] Step 4: create the AWS and Snowflake accounts ([guide](docs/01_accounts_and_s3.md))
- [x] Step 5: create the S3 bucket and upload the file ([guide](docs/01_accounts_and_s3.md))
- [x] Step 6: Snowflake database, raw table and file format ([SQL](snowflake/01_setup.sql))
- [x] Step 7: let Snowflake read the bucket ([guide](docs/02_connect_snowflake_to_s3.md))
- [x] Step 8: load the data ([SQL](snowflake/03_load_data.sql))
- [x] Step 9: build the clean analytics table ([SQL](snowflake/04_clean_data.sql))
- [x] Step 10: Power BI dashboard ([guide](docs/03_power_bi.md))
- [x] Step 11: final checks and clean-up

See the [project plan](docs/project_plan.md) for details.

## Final checks

- **Totals match at every stage:** the CSV, the S3 file (same MD5 fingerprint), Snowflake's raw and clean tables and the Power BI cards all give 9,994 rows, $2.30M sales and $286.40K profit.
- **No secrets on GitHub:** the whole history was scanned for keys, passwords and account IDs. Snowflake reads S3 through an IAM role, so no AWS keys exist anywhere.
- **Leftovers removed:** an earlier test bucket and IAM role were deleted, leaving one private bucket and one read-only role.
- **Low running cost:** the X-Small warehouse suspends after 1 minute idle and resumes on its own when a query runs.

## Credit

Based on the tutorial [AWS S3 to Snowflake ETL Pipeline](https://www.youtube.com/watch?v=VL6XbZeJzK8) by Richard Quainoo, adapted for the Superstore dataset.
