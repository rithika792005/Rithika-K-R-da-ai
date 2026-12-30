use trustbank;
-- total balance across all branches --

SELECT SUM(current_balance) from accounts;

-- avg account balance --
SELECT avg(current_balance) as total_balance from accounts;

-- how many accounts are available --
SELECT count(account_id) from accounts;

-- count non null customer id --
SELECT count(distinct customer_id) from customers;

-- highest and lowest account balance --
SELECT MAX(account_balance) AS highest_balance , MIN(account_balance) AS lowest_balance FROM accounts;

-- overall summary of accounts
select account_type,count(*) from accounts group by account_type;
SELECT status,count(*) from accounts group by status;

-- total balance by accounts --
SELECT distinct account_type,sum(current_balance) from accounts group by account_type;

-- total transcation by tranasction type --
SELECT distinct txn_type,count(*) from transctions group by txn_type;

-- transctions analysis by channel --
SELECT count(distinct_channel) as no_of_channel from transactions;

-- no of time each channel --
SELECT distinct channel, count(*) from transactions group by channel;

-- maximum use channel --
SELECT distinct channel, count(*) as times from transactions group by channel 
order by times desc limit 1;
SELECT channel, COUNT(*) AS times FROM transactions GROUP BY channel
HAVING COUNT(*) = (
    SELECT MAX(channel_count)
    FROM (
        SELECT COUNT(*) AS channel_count
        FROM transactions
        GROUP BY channel
    ) AS temp
);

-- debit and credit transactions across different channels--
SELECT channel,COUNT(*) AS total_transactions FROM transactions GROUP BY channel;
SELECT txn_type,COUNT(*) AS total_transactions FROM transactions GROUP BY txn_type;
SELECT channel,txn_type,COUNT(*) AS total_transactions FROM transactions
GROUP BY channel, txn_type ORDER BY channel;

-- Account types having a total balance greater than ₹10 lakh--
SELECT account_type,SUM(current_balance) AS total_balance FROM accounts GROUP BY account_type;
SELECT account_type,SUM(current_balance) AS total_balance FROM accounts GROUP BY account_type
HAVING SUM(current_balance) > 1000000;

-- active accounts and display only account types having more than 100 accounts--
SELECT * FROM accounts WHERE status = 'Active';
SELECT account_type,COUNT(*) AS total_accounts FROM accounts WHERE status = 'Active' GROUP BY account_type;
SELECT account_type,COUNT(*) AS total_accounts FROM accounts WHERE status = 'Active'
GROUP BY account_type HAVING COUNT(*) > 100;

-- account balances using Case--
SELECT account_id,current_balance FROM accounts;
SELECT account_id,current_balance,
    CASE
        WHEN current_balance >= 100000 THEN 'High Balance'
        WHEN current_balance >= 50000 THEN 'Medium Balance'
        ELSE 'Low Balance'
    END AS balance_category FROM accounts;
