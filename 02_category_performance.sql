
-- 02_category_performance.sql
-- Project: Yogurt Category Performance & Shopper Behavior Analysis
-- Purpose: Measure overall yogurt category performance and compare National vs. Private Brand.

-- 1. Overall yogurt category performance
SELECT
    COUNT(*) AS transaction_lines,
    COUNT(DISTINCT t.PRODUCT_ID) AS products_purchased,
    COUNT(DISTINCT t.HOUSEHOLD_KEY) AS purchasing_households,
    COUNT(DISTINCT t.BASKET_ID) AS shopping_baskets,
    SUM(t.QUANTITY) AS total_units,
    ROUND(SUM(t.SALES_VALUE), 2) AS total_sales
FROM transactions t
INNER JOIN products p
    ON t.PRODUCT_ID = p.PRODUCT_ID
WHERE
    p.COMMODITY_DESC ILIKE '%yogurt%'
    OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%';

-- 2. Compare National vs. Private Brand performance
SELECT
    p.BRAND,
    COUNT(*) AS transaction_lines,
    COUNT(DISTINCT t.PRODUCT_ID) AS products,
    COUNT(DISTINCT t.HOUSEHOLD_KEY) AS households,
    SUM(t.QUANTITY) AS units_sold,
    ROUND(SUM(t.SALES_VALUE), 2) AS sales,
    ROUND(
        SUM(t.SALES_VALUE) / NULLIF(SUM(t.QUANTITY), 0),
        2
    ) AS sales_per_unit
FROM transactions t
INNER JOIN products p
    ON t.PRODUCT_ID = p.PRODUCT_ID
WHERE
    p.COMMODITY_DESC ILIKE '%yogurt%'
    OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%'
GROUP BY p.BRAND
ORDER BY sales DESC;
