-- Query 3: Marketing Effectiveness Analysis (ROAS and CPA)

-- CTE 1: Aggregate Transaction and Advertising Data by Category and Region
WITH MarketingAggregates AS (
    SELECT
        "Category",
        "Region",
        SUM("Revenue") AS total_revenue,
        SUM("Ad_Spend") AS total_ad_spend,
        SUM("Units_Sold") AS total_units_sold,
        COUNT("Transaction_ID") AS total_transactions -- Proxy for Acquisitions
    FROM
        public.ecom_transactions
    -- Filter out transactions where no advertising data or revenue exists
    WHERE
        "Ad_Spend" IS NOT NULL
        AND "Revenue" > 0
    GROUP BY
        "Category",
        "Region"
)

-- Final Query: Calculate ROAS and CPA
SELECT
    "Category",
    "Region",
    T1.total_revenue,
    T1.total_ad_spend,
    T1.total_transactions,

    -- 1. Calculate ROAS: Total Revenue / Total Ad Spend
    -- Use NULLIF to prevent division by zero, returning NULL if total_ad_spend is 0
    ROUND(
        (T1.total_revenue / NULLIF(T1.total_ad_spend, 0))::NUMERIC, 2
    ) AS return_on_ad_spend,

    -- 2. Calculate CPA: Total Ad Spend / Total Transactions
    ROUND(
        (T1.total_ad_spend / NULLIF(T1.total_transactions, 0))::NUMERIC, 2
    ) AS cost_per_acquisition

FROM
    MarketingAggregates AS T1
-- Filter to focus only on combinations where advertising actually resulted in transactions
WHERE
    T1.total_transactions > 0
ORDER BY
    return_on_ad_spend DESC, -- Prioritize the highest ROAS
    T1.total_revenue DESC;