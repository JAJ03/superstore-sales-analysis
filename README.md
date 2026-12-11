# Superstore | Sales & Profitability Analysis

![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat-square)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite)
![Tableau](https://img.shields.io/badge/Tableau-E97627?style=flat-square&logo=tableau)
![Excel](https://img.shields.io/badge/Excel-217346?style=flat-square)

## Project Overview

An end-to-end retail analytics project examining nearly 10,000 transaction lines from 2014–2017 to identify sales trends, profitability drivers, regional performance, and discounting opportunities.

## Interactive Dashboard

![Superstore Dashboard](images/dashboard.png)

[View Interactive Tableau Dashboard](PASTE_TABLEAU_PUBLIC_LINK_HERE)

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Sales | $2.30M |
| Total Profit | $286.4K |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |

## Project Workflow

1. **Excel** — Data cleaning and preparation.
2. **SQLite** — Relational database management.
3. **SQL** — Data transformation, aggregation, and analysis.
4. **Tableau** — Interactive dashboard development and visualization.

## SQL Analysis

Analytical techniques include:

- Common Table Expressions (CTEs)
- Window functions (RANK, ROW_NUMBER, LAG)
- Aggregate functions
- CASE statements
- Data validation
- Business KPI calculations

[View SQL Queries](sql/analysis_queries.sql)

The SQL scripts were reconstructed during portfolio documentation.

## Key Findings

- **Regional Performance:** The West generated approximately $725.5K in sales, accounting for 31.6% of total revenue.
- **Category Profitability:** Technology contributed approximately 50.8% of total profit.
- **Furniture Performance:** Furniture accounted for only 6.4% of total profit.
- **Discount Analysis:** Higher discounts appear to be associated with increased profitability risk.
- **Seasonality:** November generated the highest combined monthly sales.

## Data Validation

- Calculated overall profit margin using total profit divided by total sales.
- Used distinct order IDs to prevent duplicate order counting.
- Analyzed discounts at the transaction-line level rather than summing percentages.
- Tested dashboard filters to ensure consistent KPI calculations.

## Business Recommendations

- Investigate furniture pricing, costs, and profitability.
- Review discounting practices to reduce unprofitable transactions.
- Align inventory planning with seasonal demand.
- Evaluate opportunities for growth in lower-performing regions.

## Repository Structure

| Folder | Contents |
|---|---|
| [data](data/) | Cleaned and transformed datasets |
| [sql](sql/) | SQL analysis scripts |
| [results](results/) | Exported analytical results |
| [tableau](tableau/) | Packaged Tableau workbook |
| [images](images/) | Dashboard preview |

## Author

**Jack Jaent**

B.S. Information and Decision Sciences

University of Illinois Chicago
