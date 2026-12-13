
-- 05_promotional_analysis.sql
-- Purpose: Analyze yogurt category promotional activity
-- and compare National vs. Private Label products.

-- 1. Overall yogurt promotional activity

SELECT
    COUNT(*) AS transaction_lines,

    COUNT(*) FILTER (
        WHERE RETAIL_DISC < 0
    ) AS retail_discount_lines,

    COUNT(*) FILTER (
        WHERE COUPON_DISC < 0
    ) AS coupon_discount_lines,

    COUNT(*) FILTER (
        WHERE COUPON_MATCH_DISC < 0
    ) AS coupon_match_discount_lines,

    ROUND(ABS(SUM(RETAIL_DISC)), 2) AS retail_discount_dollars,
    ROUND(ABS(SUM(COUPON_DISC)), 2) AS coupon_discount_dollars,
    ROUND(ABS(SUM(COUPON_MATCH_DISC)), 2) AS coupon_match_discount_dollars

FROM transactions t
INNER JOIN products p
    ON t.PRODUCT_ID = p.PRODUCT_ID

WHERE
    p.COMMODITY_DESC ILIKE '%yogurt%'
    OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%';


-- 2. Promotional activity by brand classification

SELECT
    p.BRAND,
    COUNT(*) AS transaction_lines,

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
        ) / COUNT(*),
        1
    ) AS percent_discounted_lines,

    COUNT(*) FILTER (
        WHERE t.RETAIL_DISC < 0
    ) AS retail_discount_lines,

    COUNT(*) FILTER (
        WHERE t.COUPON_DISC < 0
    ) AS coupon_discount_lines,

    COUNT(*) FILTER (
        WHERE t.COUPON_MATCH_DISC < 0
    ) AS coupon_match_discount_lines,

    ROUND(ABS(SUM(t.RETAIL_DISC)), 2) AS retail_discount_dollars,
    ROUND(ABS(SUM(t.COUPON_DISC)), 2) AS coupon_discount_dollars,
    ROUND(ABS(SUM(t.COUPON_MATCH_DISC)), 2) AS coupon_match_discount_dollars,

    ROUND(SUM(t.SALES_VALUE), 2) AS sales

FROM transactions t
INNER JOIN products p
    ON t.PRODUCT_ID = p.PRODUCT_ID

WHERE
    p.COMMODITY_DESC ILIKE '%yogurt%'
    OR p.SUB_COMMODITY_DESC ILIKE '%yogurt%'

GROUP BY p.BRAND
ORDER BY sales DESC;
