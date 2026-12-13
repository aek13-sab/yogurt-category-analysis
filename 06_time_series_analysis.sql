
-- 06_time_series_analysis.sql
-- Purpose: Analyze weekly yogurt category performance,
-- promotional activity, and contribution to total grocery sales.

-- 1. Weekly yogurt category performance

SELECT
    t.WEEK_NO AS week_number,
    COUNT(*) AS transaction_lines,
    COUNT(DISTINCT t.BASKET_ID) AS shopping_baskets,
    COUNT(DISTINCT t.HOUSEHOLD_KEY) AS purchasing_households,
    SUM(t.QUANTITY) AS units_sold,
    ROUND(SUM(t.SALES_VALUE), 2) AS sales,

    COUNT(*) FILTER (
        WHERE t.RETAIL_DISC < 0
           OR t.COUPON_DISC < 0
           OR t.COUPON_MATCH_DISC < 0
    ) AS discounted_lines,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE t.RETAIL_DISC < 0
               OR t.COUPON_DISC < 0
               OR t.COUPON_MATCH_DISC < 0
        ) / COUNT(*), 1
    ) AS discounted_line_rate

FROM transactions t
JOIN products p ON t.PRODUCT_ID = p.PRODUCT_ID
WHERE p.COMMODITY_DESC ILIKE '%yogurt%'
   OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%'
GROUP BY t.WEEK_NO
ORDER BY t.WEEK_NO;


-- 2. Weekly sales normalized by dataset active days

WITH dataset_week_coverage AS (
    SELECT
        WEEK_NO AS week_number,
        COUNT(DISTINCT DAY) AS dataset_active_days
    FROM transactions
    GROUP BY WEEK_NO
),
yogurt_weekly AS (
    SELECT
        t.WEEK_NO AS week_number,
        COUNT(*) AS transaction_lines,
        SUM(t.QUANTITY) AS units_sold,
        COUNT(DISTINCT t.BASKET_ID) AS shopping_baskets,
        COUNT(DISTINCT t.HOUSEHOLD_KEY) AS purchasing_households,
        SUM(t.SALES_VALUE) AS sales,
        COUNT(*) FILTER (
            WHERE t.RETAIL_DISC < 0
               OR t.COUPON_DISC < 0
               OR t.COUPON_MATCH_DISC < 0
        ) AS discounted_lines
    FROM transactions t
    JOIN products p ON t.PRODUCT_ID = p.PRODUCT_ID
    WHERE p.COMMODITY_DESC ILIKE '%yogurt%'
       OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%'
    GROUP BY t.WEEK_NO
)
SELECT
    y.week_number,
    c.dataset_active_days,
    y.transaction_lines,
    y.units_sold,
    y.shopping_baskets,
    y.purchasing_households,
    ROUND(y.sales, 2) AS weekly_sales,
    ROUND(y.sales / c.dataset_active_days, 2) AS sales_per_active_day,
    ROUND(
        100.0 * y.discounted_lines / y.transaction_lines, 1
    ) AS discounted_line_rate
FROM yogurt_weekly y
JOIN dataset_week_coverage c
    ON y.week_number = c.week_number
ORDER BY y.week_number;


-- 3. Weekly yogurt contribution to total grocery sales

WITH total_weekly_sales AS (
    SELECT
        WEEK_NO AS week_number,
        COUNT(*) AS total_transaction_lines,
        SUM(SALES_VALUE) AS total_sales
    FROM transactions
    GROUP BY WEEK_NO
),
yogurt_weekly_sales AS (
    SELECT
        t.WEEK_NO AS week_number,
        COUNT(*) AS yogurt_transaction_lines,
        SUM(t.SALES_VALUE) AS yogurt_sales
    FROM transactions t
    JOIN products p ON t.PRODUCT_ID = p.PRODUCT_ID
    WHERE p.COMMODITY_DESC ILIKE '%yogurt%'
       OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%'
    GROUP BY t.WEEK_NO
)
SELECT
    t.week_number,
    t.total_transaction_lines,
    y.yogurt_transaction_lines,
    ROUND(t.total_sales, 2) AS total_sales,
    ROUND(y.yogurt_sales, 2) AS yogurt_sales,
    ROUND(
        100.0 * y.yogurt_sales / NULLIF(t.total_sales, 0), 2
    ) AS yogurt_sales_share,
    ROUND(
        100.0 * y.yogurt_transaction_lines
        / NULLIF(t.total_transaction_lines, 0), 2
    ) AS yogurt_transaction_line_share
FROM total_weekly_sales t
JOIN yogurt_weekly_sales y
    ON t.week_number = y.week_number
ORDER BY t.week_number;


-- 4. Overall weekly sales summary

WITH weekly_sales AS (
    SELECT
        t.WEEK_NO AS week_number,
        SUM(t.SALES_VALUE) AS yogurt_sales
    FROM transactions t
    JOIN products p ON t.PRODUCT_ID = p.PRODUCT_ID
    WHERE p.COMMODITY_DESC ILIKE '%yogurt%'
       OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%'
    GROUP BY t.WEEK_NO
),
weekly_total AS (
    SELECT
        WEEK_NO AS week_number,
        SUM(SALES_VALUE) AS total_sales
    FROM transactions
    GROUP BY WEEK_NO
)
SELECT
    COUNT(*) AS weeks_analyzed,
    ROUND(AVG(y.yogurt_sales), 2) AS avg_weekly_yogurt_sales,
    ROUND(MIN(y.yogurt_sales), 2) AS lowest_weekly_sales,
    ROUND(MAX(y.yogurt_sales), 2) AS highest_weekly_sales,
    ROUND(
        AVG(100.0 * y.yogurt_sales / NULLIF(t.total_sales, 0)), 2
    ) AS avg_yogurt_sales_share
FROM weekly_sales y
JOIN weekly_total t
    ON y.week_number = t.week_number;
