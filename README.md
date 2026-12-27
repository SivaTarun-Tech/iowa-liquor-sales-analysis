# Iowa Liquor Sales Analysis

SQL analysis of real public data using Google BigQuery.

**Question:** Why were January–April 2026 liquor sales lower than in 2025?

**Data:** `bigquery-public-data.iowa_liquor_sales.sales`. It records wholesale liquor purchases by Iowa stores, not sales to consumers. The data used here runs to 30 April 2026.

## Key findings
- Annual sales grew about 75%, from $255.2M (2012) to a peak of $447.2M (2024), then fell about 5% in 2025.
- January–April 2026 sales were $126.4M, down 3.9% on the same months of 2025.
- Litres sold fell 5.4%, while the average price per litre rose 1.6%.
- Canadian whiskies fell by $1.53M (10.2%), about 30% of the net decline.
- ![Biggest category sales drops, January to April 2026 vs 2025](category_drop.png)

## Suggested next steps for the business
- Check which Canadian whisky products and stores drove the drop.
- Review stock levels for that category before reordering.

## Data checks and limits
- 10 rows from 2012 have no sales value.
- County is missing in some rows (about 4.3% in 2016).
- The queries show what changed, not why customers or stores changed their buying.

## Skills used
SQL, BigQuery, aggregation, conditional logic, data quality checks, year-over-year comparison

SQL file: [sql/queries.sql](sql/queries.sql)
