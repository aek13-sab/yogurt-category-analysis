-- 01_data_exploration.sql
-- Project: Yogurt Category Performance & Shopper Behavior Analysis
-- Purpose: Inspect source tables, understand data structure, and identify yogurt products.

-- 1. Review available tables
SHOW TABLES;

-- 2. Inspect table structures
DESCRIBE products;
DESCRIBE transactions;
DESCRIBE demographics;

-- 3. Verify row counts
SELECT COUNT(*) AS product_records FROM products;
SELECT COUNT(*) AS transaction_records FROM transactions;
SELECT COUNT(*) AS demographic_records FROM demographics;

-- 4. Review product departments
SELECT
    DEPARTMENT,
    COUNT(*) AS product_count
FROM products
GROUP BY DEPARTMENT
ORDER BY product_count DESC;

-- 5. Identify yogurt products
SELECT
    COMMODITY_DESC,
    SUB_COMMODITY_DESC,
    BRAND,
    COUNT(*) AS product_count
FROM products
WHERE
    COMMODITY_DESC ILIKE '%yogurt%'
    OR SUB_COMMODITY_DESC ILIKE '%yogurt%'
GROUP BY
    COMMODITY_DESC,
    SUB_COMMODITY_DESC,
    BRAND
ORDER BY product_count DESC;

-- 6. Count yogurt products by brand classification
SELECT
    BRAND,
    COUNT(DISTINCT PRODUCT_ID) AS product_count
FROM products
WHERE
    COMMODITY_DESC ILIKE '%yogurt%'
    OR SUB_COMMODITY_DESC ILIKE '%yogurt%'
GROUP BY BRAND
ORDER BY product_count DESC;

-- 7. Inspect transaction date and week coverage
SELECT
    MIN(DAY) AS first_dataset_day,
    MAX(DAY) AS last_dataset_day,
    COUNT(DISTINCT DAY) AS distinct_transaction_days,
    MIN(WEEK_NO) AS first_week,
    MAX(WEEK_NO) AS last_week
FROM transactions;