# Retail Sales Analysis

An analysis of the Sample Superstore dataset: where a retailer makes money, where it loses it, and what the discounts are doing to profit. I did the work in four tools, each one reproducing the same totals:

- **Python (pandas):** exploratory analysis in a notebook
- **SQL (SQLite):** nine scripts, from data validation through to business queries
- **Excel:** pivot tables and charts
- **Power BI:** a one-page dashboard

## Headline numbers

| | |
|---|---:|
| Sales | $2,326,534 |
| Profit | $292,297 |
| Profit margin | 12.56% |
| Orders | 5,111 |
| Customers | 804 |
| Order lines | 10,194 |

## What I found

- **Technology** has the most sales ($839,893) and profit ($146,543). **Furniture** sells nearly as much ($754,748) but keeps only a 2.61% margin.
- Inside Furniture, **Tables lose $17,753** and Bookcases lose $3,632. Supplies also loses money (-$1,171).
- **West** has the best regional margin (14.98%) and **Central** the worst (7.92%). Texas, Ohio and Pennsylvania lose the most of any states.
- **Discounts are the clearest pattern.** Lines with no discount earn a 29.56% margin. Every discount level from 30% up loses money overall, and all 424 lines at 70% and all 301 lines at 80% were loss-making.
- 159 of 804 customers have a negative total profit. The biggest customer by sales, Sean Miller ($25,043), lost $1,981. The most profitable is Tamara Chand ($8,981).
- Consumer is the biggest segment by sales; Home Office has the best margin (14.02%).

The discount result is an association. The data has no cost column and I haven't controlled for product mix, so I can't say the discounts caused the losses. The next thing to check would be the discounts on Tables and Bookcases.

## Dashboard

![Retail Sales Dashboard](images/Retail_Sales_Dashboard.png)

Four KPI cards (sales, profit, orders, margin), sales vs profit by category, sales by region, sales by segment, a monthly sales trend, the top five products, and slicers for region, category and year.

File: [`dashboard/Retail_Sales_Dashboard.pbix`](dashboard/Retail_Sales_Dashboard.pbix) (open in Power BI Desktop)

## Excel report

[`reports/Retail_Sales_Analysis.xlsx`](reports/Retail_Sales_Analysis.xlsx) has pivot tables and charts for category, region, customers and monthly trends, plus a short insights sheet.

## About the data

Source: the Tableau Sample Superstore file (`data/raw/sample_-_superstore.xls`), 10,194 rows and 21 columns, order dates from 3 Jan 2023 to 30 Dec 2026.

- **Dates:** I ran this analysis on 24 Nov 2026, and 553 order lines are dated after that day ($109,558 in sales, $10,938 in profit). I kept them, but 2026 shouldn't be read as a finished year.
- **Repeated lines:** two order lines appear twice with every field identical except `Row ID`. I kept them because the data can't tell me whether they're errors.
- **Sample data:** none of this describes a real company.

## Running it

```bash
pip install -r requirements.txt
jupyter notebook notebooks/01_data_exploration.ipynb
```

For the SQL scripts, see [README_SQL.md](README_SQL.md).

## Repository layout

```text
data/raw/          source file
notebooks/         01_data_exploration.ipynb
sql/               01 to 09, run in order
reports/           Retail_Sales_Analysis.xlsx
dashboard/         Retail_Sales_Dashboard.pbix
images/            dashboard screenshot
```
