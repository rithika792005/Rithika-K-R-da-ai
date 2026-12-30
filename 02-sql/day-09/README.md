# Day 09 – PayWave KPI Analysis

## Objective
To analyse PayWave transaction data using SQL aggregate functions and generate important business KPIs.

## Tools Used
- MySQL Workbench
- MySQL
- SQL

## Tasks Completed

### Part A – Data Quality Audit
- Checked failed transactions with cashback.
- Audited user city values.
- Analysed merchant category values.
- Identified potential duplicate transactions.

### Part B – KPI Analysis
- Analysed transaction status distribution.
- Calculated GMV, successful payments and average ticket size.
- Analysed monthly GMV and Monthly Active Users (MAU).
- Calculated GMV by merchant category.
- Analysed users by KYC level and device OS.
- Identified weekly bank failure rates.
- Analysed cashback by campaign.
- Calculated monthly user signups by campaign.
- Created an additional KPI for transaction success rate.

## Business Rule
Only **Success** transactions are considered for GMV, active users, cashback and MDR calculations, as specified in BRL-01.

## SQL File
`paywave-kpis.sql`

## Learning Outcomes
- Practised SQL aggregate functions such as `COUNT()`, `SUM()`, and `AVG()`.
- Used `GROUP BY`, `ORDER BY`, and `HAVING`.
- Applied `CASE` statements and subqueries.
- Used date functions for monthly and weekly analysis.
- Used joins to combine transaction and merchant data.
- Learned to calculate business KPIs using SQL.

## Conclusion
Completed PayWave data quality checks and KPI analysis using MySQL. These queries help understand transaction performance, customer activity, cashback distribution and bank failure trends.
