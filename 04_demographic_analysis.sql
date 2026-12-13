
-- =====================================================
-- PROJECT: Yogurt Category Performance & Shopper Analysis
-- FILE: 04_demographic_analysis.sql
-- PURPOSE: Analyze yogurt purchasing across household
--          demographic segments.
-- =====================================================

WITH yogurt_purchases AS (
    SELECT
        t.household_key,
        COUNT(DISTINCT t.basket_id) AS yogurt_baskets,
        SUM(t.quantity) AS units_purchased,
        SUM(t.sales_value) AS yogurt_sales
    FROM transactions t
    INNER JOIN products p
        ON t.product_id = p.product_id
    WHERE
        p.commodity_desc ILIKE '%yogurt%'
        OR p.sub_commodity_desc ILIKE '%yogurt%'
    GROUP BY t.household_key
),

demographic_segments AS (
    SELECT 'AGE' AS demographic_field,
           AGE_DESC AS segment,
           household_key
    FROM demographics

    UNION ALL

    SELECT 'INCOME', INCOME_DESC, household_key
    FROM demographics

    UNION ALL

    SELECT 'HOUSEHOLD SIZE', HOUSEHOLD_SIZE_DESC, household_key
    FROM demographics

    UNION ALL

    SELECT 'HOUSEHOLD COMPOSITION', HH_COMP_DESC, household_key
    FROM demographics

    UNION ALL

    SELECT 'HOMEOWNERSHIP', HOMEOWNER_DESC, household_key
    FROM demographics

    UNION ALL

    SELECT 'CHILDREN', KID_CATEGORY_DESC, household_key
    FROM demographics
)

SELECT
    d.demographic_field,
    d.segment,
    COUNT(*) AS segment_households,
    COUNT(y.household_key) AS yogurt_buying_households,

    ROUND(
        100.0 * COUNT(y.household_key) / COUNT(*), 1
    ) AS yogurt_purchase_rate,

    ROUND(COALESCE(SUM(y.yogurt_sales), 0), 2)
        AS total_yogurt_sales,

    SUM(COALESCE(y.units_purchased, 0)) AS total_units,

    ROUND(AVG(y.yogurt_sales), 2)
        AS avg_sales_per_yogurt_buyer,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE y.yogurt_baskets >= 2
        ) / NULLIF(COUNT(y.household_key), 0), 1
    ) AS repeat_purchase_rate

FROM demographic_segments d

LEFT JOIN yogurt_purchases y
    ON d.household_key = y.household_key

GROUP BY
    d.demographic_field,
    d.segment

ORDER BY
    d.demographic_field,
    yogurt_purchase_rate DESC;
