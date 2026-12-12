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
- [ ] Step 4: decide what the dashboard should answer
- [ ] Step 5: S3 bucket and access
- [ ] Step 6: Snowflake setup and loading
- [ ] Step 7: clean and organise the data
- [ ] Step 8: Power BI dashboard
- [ ] Step 9: final checks
