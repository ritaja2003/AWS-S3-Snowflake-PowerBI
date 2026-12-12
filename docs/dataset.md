# The Superstore dataset

File: [`data/superstore.csv`](../data/superstore.csv), an unchanged copy of the Superstore sample sales file.

## What it is

Sales records for a US retailer of furniture, office supplies and technology. **Each row is one product line on an order**, so an order with three products has three rows.

| | |
|---|---|
| Rows | 9,994 |
| Columns | 21 |
| Orders | 5,009 |
| Customers | 793 |
| Order dates | 3 January 2014 to 30 December 2017 |
| Empty cells | None |

## Columns

| Group | Columns |
|---|---|
| Order | Row ID, Order ID, Order Date, Ship Date, Ship Mode |
| Customer | Customer ID, Customer Name, Segment |
| Place | Country, City, State, Postal Code, Region |
| Product | Product ID, Category, Sub-Category, Product Name |
| Numbers | Sales, Quantity, Discount, Profit |

Discount is a fraction: `0.2` means 20%.

## Totals to check against

After each stage (S3, Snowflake, Power BI) these numbers should still match. If they don't, something was lost or changed on the way.

| Rows | Sales | Profit | Quantity |
|---|---|---|---|
| 9,994 | 2,297,200.8603 | 286,397.0217 | 37,873 |

| Year | Orders | Sales | Profit |
|---|---|---|---|
| 2014 | 969 | 484,247.50 | 49,543.97 |
| 2015 | 1,038 | 470,532.51 | 61,618.60 |
| 2016 | 1,315 | 609,205.60 | 81,795.17 |
| 2017 | 1,687 | 733,215.26 | 93,439.27 |

## First look

| Category | Sales | Profit | Profit as % of sales |
|---|---|---|---|
| Technology | 836,154.03 | 145,454.95 | 17.4% |
| Furniture | 741,999.80 | 18,451.27 | 2.5% |
| Office Supplies | 719,047.03 | 122,490.80 | 17.0% |

- Furniture sells well but makes very little profit.
- 1,871 of the 9,994 rows (19%) lost money.
- Sales dipped slightly in 2015, then grew in 2016 and 2017.

## Problems in the data and how we'll handle them

| # | Problem | How many | What we'll do |
|---|---|---|---|
| 1 | The file uses Windows-1252 text encoding, not UTF-8 | 367 rows have special characters | Tell Snowflake the encoding when loading |
| 2 | Postal codes lost their leading zero (`02109` became `2109`) | 438 rows, in CT, MA, ME, NH, NJ and RI | Store as text and pad to 5 digits |
| 3 | Two rows are identical apart from Row ID (3406 and 3407) | 1 pair | **To decide:** count it once or twice |
| 4 | Same product appears twice on one order with different quantities | 7 pairs | Keep both; they look like separate lines |
| 5 | One Product ID is used for different products | 32 IDs | Identify a product by ID and name together |
| 6 | Non-breaking spaces (look like normal spaces but aren't) in product names | 225 rows | Replace with normal spaces |
| 7 | Extra spaces at the start or end of product names | 16 rows | Trim them |
| 8 | Dates are text in month/day/year order | All rows | Convert to real dates, stating the order |

The original file is never edited. All fixes happen in Snowflake, so the original can always be compared with the cleaned version.
