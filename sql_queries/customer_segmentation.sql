-- Query 2: High-Value Customer Segmentation and Behavioral Timing

-- CTE 1: Calculate key metrics per Customer_ID
WITH CustomerRevenue AS (
    SELECT
        "Customer_ID",
        SUM("Revenue") AS total_revenue,
        COUNT("Transaction_ID") AS total_transactions,
        AVG("Revenue") AS average_order_value
    FROM
        public.ecom_transactions
    GROUP BY
        "Customer_ID"
),

-- CTE 2: Rank customers by revenue and assign them to a decile (1 to 10)
RankedCustomers AS (
    SELECT
        "Customer_ID",
        total_revenue,
        average_order_value,
        -- NTILE(10) divides customers into 10 groups (deciles) based on revenue
        NTILE(10) OVER (ORDER BY total_revenue DESC) AS revenue_decile
    FROM
        CustomerRevenue
),

-- CTE 3: Use LAG to find the time difference between consecutive transactions for each customer
SequentialTransactions AS (
    SELECT
        "Customer_ID",
        "Transaction_Date",
        -- Find the date of the customer's last transaction
        LAG("Transaction_Date", 1) OVER (
            PARTITION BY "Customer_ID"
            ORDER BY "Transaction_Date"
        ) AS previous_transaction_date
    FROM
        public.ecom_transactions
)

-- Final Query: Summarize the behavior of the Top 10% (Decile 1) vs. all others
SELECT
    CASE
        WHEN T1.revenue_decile = 1 THEN 'Top 10% (High Value)'
        WHEN T1.revenue_decile > 1 THEN 'Remaining 90% (Standard Value)'
        ELSE 'Other'
    END AS customer_segment,

    COUNT(DISTINCT T1."Customer_ID") AS distinct_customers,
    ROUND(AVG(T1.total_revenue)::NUMERIC, 2) AS avg_segment_lifetime_revenue,
    ROUND(AVG(T1.average_order_value)::NUMERIC, 2) AS avg_segment_aov,

    -- Calculate the average days between transactions for each segment
    ROUND(AVG(
        -- PostgreSQL syntax to find the difference in days
        EXTRACT(EPOCH FROM (T2."Transaction_Date" - T2.previous_transaction_date)) / 86400
    )::NUMERIC, 2) AS avg_days_between_purchases

FROM
    RankedCustomers AS T1
LEFT JOIN
    SequentialTransactions AS T2 ON T1."Customer_ID" = T2."Customer_ID"
GROUP BY
    1
ORDER BY
    avg_segment_lifetime_revenue DESC;