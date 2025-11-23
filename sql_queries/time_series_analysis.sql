-- Query 4: 7-Day Rolling Average Trend Analysis

-- CTE 1: Calculate daily aggregated metrics
WITH DailyAggregates AS (
    SELECT
        -- Cast the timestamp to DATE to group by the full day
        "Transaction_Date"::DATE AS sale_date,
        SUM("Revenue") AS daily_total_revenue,
        -- Calculate the average of the Conversion Rate for all transactions on that day
        AVG("Conversion_Rate") AS daily_avg_conversion_rate
    FROM
        public.ecom_transactions
    GROUP BY
        1
    ORDER BY
        1
)

-- Final Query: Apply the 7-day Rolling Average Window Function
SELECT
    sale_date,
    daily_total_revenue,
    daily_avg_conversion_rate,

    -- 7-Day Rolling Average of Revenue
    ROUND(
        AVG(daily_total_revenue) OVER (
            ORDER BY sale_date
            -- Define the 7-day window: the current row (0) and the 6 preceding rows
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        )::NUMERIC, 2
    ) AS rolling_avg_7day_revenue,

    -- 7-Day Rolling Average of Conversion Rate
    ROUND(
        AVG(daily_avg_conversion_rate) OVER (
            ORDER BY sale_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        )::NUMERIC, 4
    ) AS rolling_avg_7day_conversion_rate

FROM
    DailyAggregates
ORDER BY
    sale_date;