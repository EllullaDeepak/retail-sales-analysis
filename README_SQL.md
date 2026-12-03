# SQL scripts

Nine SQLite scripts. They reproduce the totals from the notebook, Excel report and dashboard (sales $2,326,534.35, profit $292,296.81, 5,111 orders, 804 customers).

## Setup

1. Load `data/raw/sample_-_superstore.xls` into a SQLite database as a table called `superstore`, keeping the original column names.
2. Order Date and Ship Date need to be stored as ISO text (`YYYY-MM-DD`). If they import as `m/d/yyyy`, SQLite's `date()` returns NULL and every date query comes back empty.
3. Window functions are used, so you need SQLite 3.25 or newer.

## Run order

| File | What it does |
|---|---|
| `01_data_validation.sql` | Quality checks on the raw table. Read-only. |
| `02_data_cleaning.sql` | Creates `superstore_cleaned` (trimmed text, ISO dates). `superstore` is left alone. |
| `03_sales_analysis.sql` | Sales and profit by category, region, state, product, segment, ship mode and time |
| `04_customer_analysis.sql` | Creates `customer_summary`, then customer profitability queries |
| `05_product_analysis.sql` | Product and sub-category performance |
| `06_regional_analysis.sql` | Region, state and city performance |
| `07_discount_analysis.sql` | Discount level vs sales and profit |
| `08_time_series_analysis.sql` | Yearly, quarterly, monthly, weekday and year-over-year |
| `09_business_insights.sql` | Loss-making products, customers and discount levels |

Run 01 and 02 first. Files 03 to 09 read from `superstore_cleaned`, and 04 builds `customer_summary` itself, so you don't need to create it by hand.

## Things to know

- File 01 finds 2 repeated lines (identical except `Row ID`). They are kept in `superstore_cleaned`.
- 553 lines are dated after 2026-11-24. Query 9 in file 08 splits the data at that date.
- Negative profit is kept. It's a real result, not a data error.
