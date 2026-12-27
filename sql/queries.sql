-- Iowa Liquor Sales analysis (BigQuery)
-- Source: bigquery-public-data.iowa_liquor_sales.sales

-- 1. Sales by year
SELECT
  EXTRACT(YEAR FROM date) AS year,
  COUNT(*) AS line_items,
  ROUND(SUM(sale_dollars), 2) AS sales_usd
FROM `bigquery-public-data.iowa_liquor_sales.sales`
GROUP BY year
ORDER BY year;

-- 2. Data quality check
SELECT
  EXTRACT(YEAR FROM date) AS year,
  MIN(date) AS first_date,
  MAX(date) AS last_date,
  COUNTIF(sale_dollars IS NULL) AS missing_sales,
  COUNTIF(category_name IS NULL) AS missing_category,
  COUNTIF(county IS NULL) AS missing_county
FROM `bigquery-public-data.iowa_liquor_sales.sales`
GROUP BY year
ORDER BY year;

-- 3. January to April comparison
SELECT
  EXTRACT(YEAR FROM date) AS year,
  ROUND(SUM(sale_dollars), 2) AS jan_apr_sales_usd,
  ROUND(SUM(volume_sold_liters), 2) AS jan_apr_liters,
  ROUND(SUM(sale_dollars) / SUM(volume_sold_liters), 2) AS usd_per_liter
FROM `bigquery-public-data.iowa_liquor_sales.sales`
WHERE EXTRACT(MONTH FROM date) BETWEEN 1 AND 4
  AND EXTRACT(YEAR FROM date) >= 2021
GROUP BY year
ORDER BY year;

-- 4. Categories with the biggest drop (Jan to Apr, 2026 vs 2025)
SELECT
  category_name,
  ROUND(SUM(IF(EXTRACT(YEAR FROM date) = 2025, sale_dollars, 0)), 0) AS sales_2025,
  ROUND(SUM(IF(EXTRACT(YEAR FROM date) = 2026, sale_dollars, 0)), 0) AS sales_2026,
  ROUND(SUM(IF(EXTRACT(YEAR FROM date) = 2026, sale_dollars, -sale_dollars)), 0) AS change_usd
FROM `bigquery-public-data.iowa_liquor_sales.sales`
WHERE date BETWEEN '2025-01-01' AND '2025-04-30'
   OR date BETWEEN '2026-01-01' AND '2026-04-30'
GROUP BY category_name
ORDER BY change_usd
LIMIT 10;
