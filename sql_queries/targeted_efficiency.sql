-- Query 5: Marketing Efficiency Targeted at High-Value Customers (CORRECTED)

-- CTE 1: Identify the Customer_IDs that belong to the Top 10% revenue decile (Decile 1)
WITH Top10PercentCustomers AS (
    SELECT
        "Customer_ID",
        -- Rank customers by total revenue descending
        NTILE(10) OVER (ORDER BY SUM("Revenue") DESC) AS revenue_decile
    FROM
        public.ecom_transactions
    GROUP BY
        "Customer_ID"
    HAVING
        SUM("Revenue") > 0 -- Ensure only purchasing customers are included
) -- NOTE: NO COMMA HERE since the CTE block is now finished

-- Final Query: Aggregate transactions ONLY for customers in Decile 1
SELECT
    T1."Category",
    -- Segment label for clarity
    'High-Value (Top 10%)' AS customer_segment_focus,

    SUM(T1."Revenue") AS total_revenue_from_top_10,
    SUM(T1."Ad_Spend") AS total_ad_spend_for_top_10,
    COUNT(T1."Transaction_ID") AS total_transactions_from_top_10,

    -- Calculate ROAS for the Top 10% segment
    ROUND(
        (SUM(T1."Revenue") / NULLIF(SUM(T1."Ad_Spend"), 0))::NUMERIC, 2
    ) AS roas_for_top_10_segment

FROM
    public.ecom_transactions AS T1
INNER JOIN
    Top10PercentCustomers AS T2
    -- The critical join: only link transactions where the customer ID is in the Top 10% list
    ON T1."Customer_ID" = T2."Customer_ID"
WHERE
    T2.revenue_decile = 1 -- Filter to include only the highest revenue decile
GROUP BY
    T1."Category"
ORDER BY
    roas_for_top_10_segment DESC;