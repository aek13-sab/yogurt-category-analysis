
-- 03_shopper_behavior.sql
-- Project: Yogurt Category Performance & Shopper Behavior Analysis
-- Purpose: Analyze household purchasing frequency and repeat-purchase behavior.

-- 1. Summarize yogurt purchases by household and brand
WITH household_purchases AS (
    SELECT
        t.HOUSEHOLD_KEY,
        p.BRAND,
        COUNT(DISTINCT t.BASKET_ID) AS yogurt_baskets,
        SUM(t.QUANTITY) AS units_purchased,
        SUM(t.SALES_VALUE) AS household_sales
    FROM transactions t
    INNER JOIN products p
        ON t.PRODUCT_ID = p.PRODUCT_ID
    WHERE
        p.COMMODITY_DESC ILIKE '%yogurt%'
        OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%'
    GROUP BY
        t.HOUSEHOLD_KEY,
        p.BRAND
)

-- 2. Calculate repeat-purchase metrics by brand
SELECT
    BRAND,
    COUNT(*) AS purchasing_households,
    ROUND(AVG(yogurt_baskets), 2) AS avg_baskets_per_household,
    COUNT(*) FILTER (
        WHERE yogurt_baskets >= 2
    ) AS repeat_purchasing_households,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE yogurt_baskets >= 2
        ) / COUNT(*),
        1
    ) AS repeat_purchase_rate,
    ROUND(SUM(household_sales), 2) AS total_sales
FROM household_purchases
GROUP BY BRAND
ORDER BY repeat_purchase_rate DESC;
