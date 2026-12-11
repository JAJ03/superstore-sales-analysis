
# Superstore Sales & Profitability Analysis

## Project Overview

This project analyzes retail sales data from 2014–2017 using SQL and Tableau to evaluate sales performance, profitability, regional trends, and the relationship between discounts and profit.

The objective is to identify meaningful business insights and develop an interactive dashboard that supports data-driven decision-making.

## Tools & Technologies

- SQL — Data exploration, transformation, and analysis
- Tableau — Interactive dashboard and data visualization
- Excel / CSV — Dataset management
- GitHub — Project documentation and version control

## Business Objectives

- Evaluate overall sales and profitability.
- Identify the highest-performing regions and product categories.
- Analyze seasonal sales patterns.
- Evaluate the relationship between discounting and profitability.
- Identify potential opportunities to improve business performance.

## SQL Analysis

SQL was used to explore and analyze the Superstore dataset using techniques including:

- Aggregate functions
- JOINs
- CASE statements
- Common Table Expressions (CTEs)
- Window functions
- GROUP BY and ORDER BY
- Calculated business metrics

## Key Performance Indicators

| Metric | Value |
|--------|-------|
| Total Sales | $2,297,201 |
| Total Profit | $286,398 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |

## Tableau Dashboard

The interactive dashboard provides an overview of sales and profitability through the following visualizations:

- Monthly Sales Seasonality
- Sales by Region
- Profit by Category
- Sales by State
- Discount vs. Profit

Interactive filters allow users to analyze performance by year, region, and product category. All visualizations and KPI cards dynamically update based on the selected filters.


## Interactive Tableau Dashboard

![Superstore Dashboard](images/dashboard.png)


## Data Validation

During dashboard development, aggregation methods were reviewed to ensure business metrics were accurately represented.

- Profit margin was calculated by dividing total profit by total sales rather than summing individual transaction margins.
- Total orders were calculated using distinct order IDs to prevent duplicate counting.
- Discount percentages were analyzed at the transaction-line level rather than summed across transactions.
- Interactive filters were tested to confirm that dashboard metrics updated correctly.

## Key Business Findings

### Regional Performance

The West region generated approximately $725.5K in sales, accounting for 31.6% of total revenue and making it the highest-performing region by sales.

### Category Profitability

Technology generated approximately $145.5K in profit, representing 50.8% of total profit.

Furniture generated only $18.5K in profit, accounting for approximately 6.4% of total profit.

### Discount Impact

Higher discount percentages appear to be associated with negative profitability. Transactions with substantial discounts frequently generate losses, highlighting a potential opportunity to review discounting strategies.

### Sales Seasonality

November generated the highest combined monthly sales across the analyzed period, suggesting stronger demand toward the end of the calendar year.

## Business Recommendations

- Investigate furniture pricing, costs, and discounting practices to identify opportunities to improve profitability.
- Review discount policies to reduce unprofitable transactions.
- Prioritize inventory and promotional planning ahead of high-demand months.
- Investigate opportunities to improve sales performance in lower-revenue regions.

## Skills Demonstrated

- SQL querying and data analysis
- Data validation and aggregation
- Business intelligence
- KPI development
- Interactive dashboard design
- Business problem-solving
- Data storytelling

## Author

Jack Jaent

B.S. Information and Decision Sciences  
University of Illinois Chicago
