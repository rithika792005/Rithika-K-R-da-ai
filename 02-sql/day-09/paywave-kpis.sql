USE paywave;

-- Check cashback on failed payments--
SELECT COUNT(*) AS failed_cashback_count FROM transactions
WHERE status = 'Failed'
  AND cashback > 0;
  
 -- Check NULL cities and city spelling variations --
  SELECT city,COUNT(*) AS user_count FROM users GROUP BY city
ORDER BY user_count DESC;

-- City Data Quality Audit--
SELECT city,COUNT(*) AS user_count FROM users GROUP BY city
ORDER BY user_count DESC;

-- Merchant Category Audit--
SELECT category,COUNT(*) AS merchant_count FROM merchants GROUP BY category
ORDER BY merchant_count DESC;

-- Find Duplicate-Posting Candidates--
SELECT user_id,merchant_id,amount,DATE(txn_time) AS txn_date,COUNT(*) AS duplicate_count FROM transactions
GROUP BY user_id,merchant_id,amount,DATE(txn_time)
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

-- Category Mapping using CASE--
SELECT merchant_id,category,
    CASE
        WHEN LOWER(TRIM(category)) IN ('food', 'food & dining', 'food and dining')
            THEN 'Food & Dining'
        WHEN LOWER(TRIM(category)) IN ('grocery', 'groceries')
            THEN 'Grocery'
        WHEN LOWER(TRIM(category)) = 'fuel'
            THEN 'Fuel'
        WHEN LOWER(TRIM(category)) = 'travel'
            THEN 'Travel'
        WHEN LOWER(TRIM(category)) = 'shopping'
            THEN 'Shopping'
        WHEN LOWER(TRIM(category)) IN ('pharmacy', 'medical')
            THEN 'Pharmacy'
        WHEN LOWER(TRIM(category)) = 'education'
            THEN 'Education'
        WHEN LOWER(TRIM(category)) = 'entertainment'
            THEN 'Entertainment'
        ELSE 'Review'
    END AS standard_category
FROM merchants;

-- Status Mix--
SELECT status,COUNT(*) AS transaction_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM transactions),
        2
    ) AS percentage
FROM transactions
GROUP BY status
ORDER BY transaction_count DESC;

-- GMV, Successful Payments & Average Ticket by Transaction Type--
SELECT txn_type,SUM(amount) AS total_gmv,COUNT(*) AS successful_payments,
    ROUND(AVG(amount), 2) AS average_ticket FROM transactions
WHERE status = 'Success'
GROUP BY txn_type
ORDER BY total_gmv DESC;

-- Monthly GMV & Active Users--
SELECT MONTHNAME(txn_time) AS month_name,MONTH(txn_time) AS month_number,
    ROUND(SUM(amount), 2) AS monthly_gmv,
    COUNT(DISTINCT user_id) AS monthly_active_users FROM transactions
WHERE status = 'Success'
  AND YEAR(txn_time) = 2025
GROUP BY MONTH(txn_time),MONTHNAME(txn_time)
ORDER BY month_number;

-- GMV by Merchant Category--
SELECT CASE
        WHEN LOWER(TRIM(m.category)) IN ('food', 'food & dining', 'food and dining')
            THEN 'Food & Dining'
        WHEN LOWER(TRIM(m.category)) IN ('grocery', 'groceries')
            THEN 'Grocery'
        WHEN LOWER(TRIM(m.category)) = 'fuel'
            THEN 'Fuel'
        WHEN LOWER(TRIM(m.category)) = 'travel'
            THEN 'Travel'
        WHEN LOWER(TRIM(m.category)) = 'shopping'
            THEN 'Shopping'
        WHEN LOWER(TRIM(m.category)) IN ('pharmacy', 'medical')
            THEN 'Pharmacy'
        WHEN LOWER(TRIM(m.category)) = 'education'
            THEN 'Education'
        WHEN LOWER(TRIM(m.category)) = 'entertainment'
            THEN 'Entertainment'
        ELSE 'Review'
    END AS standard_category,
    ROUND(SUM(t.amount), 2) AS total_gmv
FROM transactions t
JOIN merchants m
    ON t.merchant_id = m.merchant_id
WHERE t.status = 'Success'
GROUP BY standard_category
ORDER BY total_gmv DESC;


DESCRIBE users;
SELECT
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'paywave'
  AND TABLE_NAME = 'users';
  SHOW COLUMNS FROM users;
  
  -- Users by KYC Level & Device OS, Average Age
SELECT
    kyc_level,
    device_os,
    COUNT(*) AS total_users,
    ROUND(
        AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())),
        2
    ) AS average_age
FROM users
WHERE date_of_birth IS NOT NULL
GROUP BY
    kyc_level,
    device_os
ORDER BY
    kyc_level,
    device_os;
    
    -- Weekly Failure Rate by Bank Partner--
    SELECT
    bank_partner,
    YEARWEEK(txn_time, 3) AS bank_week,
    COUNT(*) AS total_attempts,
    SUM(CASE
        WHEN status = 'Failed' THEN 1
        ELSE 0
    END) AS failed_transactions,
    ROUND(
        SUM(CASE
            WHEN status = 'Failed' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS failure_rate
FROM transactions
WHERE txn_time >= '2025-04-01'
  AND txn_time < '2025-07-01'
GROUP BY
    bank_partner,
    YEARWEEK(txn_time, 3)
HAVING COUNT(*) >= 25
ORDER BY failure_rate DESC
LIMIT 5;
-- Cashback Paid by Campaign--
SELECT
    campaign_id,
    ROUND(SUM(cashback), 2) AS total_cashback_paid,
    COUNT(*) AS cashback_payments
FROM transactions
WHERE status = 'Success'
  AND cashback > 0
GROUP BY campaign_id
ORDER BY total_cashback_paid DESC;

-- Monthly Signups by Campaign--
SELECT
    YEAR(signup_date) AS signup_year,
    MONTHNAME(signup_date) AS signup_month,
    MONTH(signup_date) AS month_number,
    COALESCE(signup_campaign, 'Organic') AS campaign,
    COUNT(*) AS total_signups
FROM users
GROUP BY
    YEAR(signup_date),
    MONTH(signup_date),
    MONTHNAME(signup_date),
    COALESCE(signup_campaign, 'Organic')
ORDER BY
    signup_year,
    month_number,
    campaign;
    
   -- One Additional KPI--
   SELECT
    COUNT(*) AS total_attempts,
    SUM(CASE
        WHEN status = 'Success' THEN 1
        ELSE 0
    END) AS successful_transactions,
    ROUND(
        SUM(CASE
            WHEN status = 'Success' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS success_rate_percentage
FROM transactions;