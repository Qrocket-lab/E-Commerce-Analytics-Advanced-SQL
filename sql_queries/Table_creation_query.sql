-- DANGER: This will permanently delete the existing table and all its data.
DROP TABLE public.ecom_transactions;

-- SQL Script for creating the table with PascalCase headers
CREATE TABLE public.ecom_transactions (
-- Transaction Data
"Transaction_ID" UUID PRIMARY KEY, -- Must match CSV header exactly
"Customer_ID" VARCHAR(50) NOT NULL,
"Product_ID" VARCHAR(50) NOT NULL,
"Transaction_Date" TIMESTAMP WITH TIME ZONE NOT NULL,

-- Product and Revenue Information
"Units_Sold" INTEGER NOT NULL,
"Discount_Applied" NUMERIC(5, 2) NOT NULL,
"Revenue" NUMERIC(10, 2) NOT NULL,
"Category" VARCHAR(50),
"Region" VARCHAR(50),

-- Advertising Metrics
"Clicks" INTEGER,
"Impressions" INTEGER,
"Conversion_Rate" NUMERIC(5, 3),
"Ad_CTR" NUMERIC(5, 3),
"Ad_CPC" NUMERIC(5, 2),
"Ad_Spend" NUMERIC(10, 2)
);

-- Optional: Add an index for faster lookups on Customer_ID
CREATE INDEX idx_customer_id ON public.ecom_transactions ("Customer_ID");