# AWS S3 → Snowflake → Power BI

A data pipeline that takes the Superstore sales file, stores it in Amazon S3, loads and cleans it in Snowflake, and shows the results in a Power BI dashboard.

```
superstore.csv  →  Amazon S3  →  Snowflake  →  Power BI
   (source)        (storage)     (load, clean)  (dashboard)
```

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
- [ ] Step 10: Power BI dashboard ([guide](docs/03_power_bi.md))
- [ ] Step 11: final checks

See the [project plan](docs/project_plan.md) for details.

## Credit

Based on the tutorial [AWS S3 to Snowflake ETL Pipeline](https://www.youtube.com/watch?v=VL6XbZeJzK8) by Richard Quainoo, adapted for the Superstore dataset.
