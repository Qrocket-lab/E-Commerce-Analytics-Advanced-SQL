# Synthetic E-Commerce Data Analysis Project

## Project Overview

This project demonstrates advanced SQL analytics on synthetic e-commerce data to uncover business insights about customer behavior, marketing efficiency, and sales trends. The analysis leverages PostgreSQL window functions, CTEs, and segmentation techniques to transform raw transaction data into actionable intelligence.

## Business Objectives

- **Customer Segmentation**: Identify high-value customers and understand their purchasing patterns
- **Marketing Optimization**: Measure advertising effectiveness across categories and regions
- **Trend Analysis**: Track sales performance and conversion rates over time
- **Targeted Strategy**: Focus marketing resources on the most profitable customer segments

## Database Schema

### Table: `ecom_transactions`

| Column | Data Type | Description | Key Attributes |
|--------|-----------|-------------|----------------|
| `"Transaction_ID"` | `UUID` | Unique transaction identifier | **Primary Key** |
| `"Customer_ID"` | `VARCHAR(50)` | Unique customer identifier | Segmentation Key |
| `"Product_ID"` | `VARCHAR(50)` | Product identifier | Categorization Key |
| `"Transaction_Date"` | `TIMESTAMP WITH TIME ZONE` | Transaction timestamp | Time-Series Analysis |
| `"Units_Sold"` | `INTEGER` | Quantity purchased | Volume Metric |
| `"Discount_Applied"` | `NUMERIC(5,2)` | Discount percentage | Pricing Metric |
| `"Revenue"` | `NUMERIC(10,2)` | Total revenue generated | Monetary Metric |
| `"Category"` | `VARCHAR(50)` | Product category | Grouping Dimension |
| `"Region"` | `VARCHAR(50)` | Geographic region | Grouping Dimension |
| `"Clicks"` | `INTEGER` | Advertising clicks | Engagement Metric |
| `"Impressions"` | `INTEGER` | Ad impressions | Reach Metric |
| `"Conversion_Rate"` | `NUMERIC(5,3)` | Conversion percentage | Efficiency Metric |
| `"Ad_CTR"` | `NUMERIC(5,3)` | Click-through rate | Ad Performance |
| `"Ad_CPC"` | `NUMERIC(5,2)` | Cost per click | Cost Metric |
| `"Ad_Spend"` | `NUMERIC(10,2)` | Total advertising cost | Budget Metric |

**Note**: Column names are case-sensitive and wrapped in double quotes to match the CSV import format.

## Advanced SQL Analytics

### Query 1: High-Value Customer Segmentation (RFM-Proxy Analysis)

**Objective**: Identify top 10% customers by revenue and analyze their purchasing behavior.

```sql
-- Uses NTILE(10) window function for decile segmentation
-- Calculates average days between purchases using LAG()
-- Compares high-value vs standard customer segments
```

**Key Insights**:
- High-value customers (Top 10%) generate significantly higher lifetime revenue
- Purchase frequency: High-value customers buy every **38.81 days** vs **59.48 days** for others
- Higher average order value indicates premium purchasing behavior

### Query 2: Marketing Effectiveness (ROAS & CPA by Category/Region)

**Objective**: Measure advertising efficiency across different product categories and geographic regions.

```sql
-- Calculates Return on Ad Spend (ROAS) and Cost Per Acquisition (CPA)
-- Uses NULLIF to handle division by zero errors
-- Groups by Category and Region for granular analysis
```

**Key Insights**:
- **Books** category shows highest ROAS across all regions (5.24-5.37)
- **North America** consistently delivers strong ROAS performance
- **Electronics** has lower ROAS (4.72-4.81) despite high revenue
- CPA ranges from $109.39-$111.58 across categories

### Query 3: Time-Series Trend Analysis (7-Day Rolling Averages)

**Objective**: Identify sales trends and smooth daily volatility for better forecasting.

```sql
-- Implements 7-day rolling window for revenue and conversion rates
-- Uses ROWS BETWEEN 6 PRECEDING AND CURRENT ROW for moving averages
-- Converts timestamps to daily aggregates for trend analysis
```

**Key Insights**:
- Rolling averages smooth out daily fluctuations and weekend patterns
- Clear identification of seasonal trends and promotional impacts
- Black Friday spike (11/29/2024) visible but smoothed in rolling average
- Stable conversion rate trends around 18-22% range

### Query 4: Targeted Marketing Efficiency (High-Value Customer ROAS)

**Objective**: Calculate advertising efficiency specifically for the top 10% customer segment.

```sql
-- Nested CTE approach to filter high-value customers first
-- INNER JOIN to isolate transactions from top decile only
-- Category-level ROAS calculation for targeted segments
```

**Key Insights**:
- **Books** category delivers highest ROAS (6.74) with high-value customers
- **Clothing** and **Home Appliances** also show strong performance (6.50, 6.34)
- All categories show improved ROAS when targeting high-value segments
- Toys and Electronics have lower but still positive high-value ROAS

## Key Performance Metrics

### Core Business Metrics
- **ROAS (Return on Ad Spend)**: Revenue generated per advertising dollar
- **CPA (Cost Per Acquisition)**: Average cost to acquire one transaction
- **Customer Lifetime Value**: Total revenue per customer segment
- **Purchase Frequency**: Average days between customer transactions
- **Conversion Rate**: Percentage of engagements resulting in sales

### Segmentation Metrics
- **Revenue Deciles**: Customer ranking by total spending
- **High-Value Threshold**: Top 10% by revenue contribution
- **Behavioral Patterns**: Purchase timing and frequency analysis

## Technical Implementation

### Environment
- **Database**: PostgreSQL (Supabase Cloud)
- **Data Volume**: Synthetic e-commerce transactions
- **Tools**: Raw SQL, CTEs, Window Functions, Aggregations

### Advanced SQL Features Used
- **Common Table Expressions (CTEs)**: Multi-step query organization
- **Window Functions**: NTILE(), LAG(), AVG() OVER()
- **Analytical Functions**: Rolling averages, rankings, partitions
- **Data Aggregation**: SUM, COUNT, AVG with GROUP BY
- **Join Operations**: INNER JOIN for segment filtering

## Sample Output Summary

### High-Value Customer Analysis
| Segment | Avg Lifetime Revenue | Avg Order Value | Purchase Frequency |
|---------|---------------------|-----------------|-------------------|
| Top 10% | $5,995.88 | $709.69 | 38.81 days |
| Remaining | $2,784.07 | $522.57 | 59.48 days |

### Category Performance (Top 10% Customers)
| Category | ROAS | Total Revenue | Ad Spend |
|----------|------|---------------|----------|
| Books | 6.74 | $2,424,719 | $359,678 |
| Clothing | 6.50 | $2,352,867 | $361,984 |
| Home Appliances | 6.34 | $2,230,972 | $352,147 |

### Regional Marketing Efficiency
| Category | Region | ROAS | CPA |
|----------|--------|------|-----|
| Books | North America | 5.37 | $111.02 |
| Books | Asia | 5.31 | $110.51 |
| Electronics | Asia | 4.72 | $111.58 |

## Business Applications

### Strategic Decisions Supported
1. **Budget Allocation**: Redirect ad spend to high-ROAS categories and regions
2. **Customer Retention**: Focus loyalty programs on high-value segment behaviors
3. **Campaign Optimization**: Use rolling averages for performance forecasting
4. **Product Strategy**: Leverage category insights for inventory planning
5. **Regional Expansion**: Identify geographic opportunities based on efficiency

### Operational Benefits
- **Data-Driven Marketing**: Replace intuition with quantitative insights
- **Segment-Specific Strategies**: Customize approaches for different customer tiers
- **Performance Monitoring**: Continuous tracking of key efficiency metrics
- **Resource Optimization**: Maximize ROI through targeted investments

## Project Structure
```
ecommerce-analytics/
├── sql_queries/
│   ├── customer_segmentation.sql
│   ├── marketing_effectiveness.sql
│   ├── time_series_analysis.sql
│   └── targeted_efficiency.sql
├── data/
│   └── synthetic_ecommerce_data.csv
├── outputs/
│   ├── customer_segments.csv
│   ├── marketing_roas.csv
│   ├── rolling_averages.csv
│   └── high_value_roas.csv
└── documentation/
    └── README.md
```

This project demonstrates how advanced SQL techniques can transform raw e-commerce data into strategic business intelligence, enabling data-driven decision making across marketing, customer management, and operational planning.
