-- Gold layer views for BI consumption

CREATE OR ALTER VIEW gold.vw_sales_summary AS
SELECT
    ingest_date,
    COUNT(DISTINCT id) AS order_count,
    SUM(amount)        AS total_sales
FROM silver.sales_api
GROUP BY ingest_date;

GO

CREATE OR ALTER VIEW gold.vw_sales_detail AS
SELECT
    id,
    name,
    amount,
    event_date,
    ingest_date
FROM silver.sales_api;
``