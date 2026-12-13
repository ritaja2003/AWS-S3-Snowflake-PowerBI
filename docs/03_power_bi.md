# Guide 3: Power BI dashboard

Covers step 10 of the [plan](project_plan.md). In the video, this is 22:05 to the end. Button names may differ slightly between Power BI versions.

## What the dashboard answers

1. Are sales and profit growing year on year?
2. Which categories and products make money, and which lose it?
3. Do bigger discounts cause losses?
4. Which regions and states perform best and worst?
5. Which customer segments are most valuable?

## A. Install Power BI Desktop

Install **Power BI Desktop** from the Microsoft Store. It's free. You don't need to sign in to a Power BI account to build the report on your laptop.

## B. Find your Snowflake server name

1. In Snowflake, click your name at the bottom left, then your account, then **View account details**.
2. Copy the **Account/Server URL**. It ends in `snowflakecomputing.com`.

## C. Connect

1. In Power BI: **Get data**, search for **Snowflake**, **Connect**.
2. **Server:** the URL from part B, without `https://`.
3. **Warehouse:** `COMPUTE_WH`.
4. Click **OK**. If asked, sign in with your Snowflake username and password. Power BI stores this on your laptop only.
5. Open **SUPERSTORE_DB**, then **ANALYTICS**, tick **ORDERS** and click **Load**.
6. Choose **Import**, as in the video.

The table should be called `ORDERS`. If it has a longer name, double-click it in the **Data** pane and rename it to `ORDERS`, so the formulas below work.

## D. Check the data arrived

Add a **Card** visual with `ROW_ID` set to **Count**. It should show **9,994**.

## E. Add the measures

Measures are saved calculations. For each one in [measures.dax](../powerbi/measures.dax): **Home**, **New measure**, paste one line, press **Enter**.

Then format them: select a measure, and in **Measure tools** set the format.

| Measure | Format |
|---|---|
| Total Sales, Total Profit, Avg Order Value | Currency |
| Profit Margin %, Avg Discount %, Loss Rows %, Sales YoY %, Profit YoY % | Percentage |
| Orders, Units Sold, Customers | Whole number |

## F. Add a calendar table (for year-on-year)

1. **Modeling**, **New table**, paste: `Dates = CALENDAR ( DATE ( 2014, 1, 1 ), DATE ( 2017, 12, 31 ) )`
2. Select the `Dates` table, then **Table tools**, **Mark as date table**, and choose the `Date` column.
3. In **Model view**, drag `Dates[Date]` onto `ORDERS[ORDER_DATE]` to link them.
4. Add the four year-on-year measures from the bottom of `measures.dax`.

## G. Build the page

| Visual | Settings |
|---|---|
| 4 cards | Total Sales, Total Profit, Profit Margin %, Orders |
| Line chart | X-axis: `Dates[Date]` by month. Y-axis: Total Sales and Total Profit |
| Bar chart | Y-axis: SUB_CATEGORY. X-axis: Total Profit. Sort by profit |
| Bar chart | Y-axis: REGION. X-axis: Total Sales and Total Profit |
| Donut chart | Legend: SEGMENT. Values: Total Sales |
| Scatter chart | X: Avg Discount %. Y: Profit Margin %. Values: SUB_CATEGORY |
| Slicers | `Dates[Date]` (year), REGION, SEGMENT, CATEGORY |

**Optional: leave out the duplicate row.** In the **Filters** pane, drag `IS_DUPLICATE` to **Filters on all pages** and tick only **False**.

## H. Check the numbers

With no slicers selected, the cards should show:

| Measure | All rows | Duplicate left out |
|---|---|---|
| Total Sales | 2,297,200.86 | 2,296,919.49 |
| Total Profit | 286,397.02 | 286,409.08 |
| Orders | 5,009 | 5,009 |
| Profit Margin % | 12.5% | 12.5% |

## I. Save

Save as `powerbi/superstore_dashboard.pbix`. That file isn't uploaded to GitHub, because it contains a copy of the data. Instead, take a screenshot of the finished page and save it as `docs/dashboard.png`, and I'll add it to the README.
