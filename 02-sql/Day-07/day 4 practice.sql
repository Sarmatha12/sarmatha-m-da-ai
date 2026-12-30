-- total balance across all accounts --
SELECT sum(current_balance) FROM accounts;
SELECT sum(current_balance) as total_balance FROM accounts;

-- average account balance --
SELECT avg(current_balance)FROM accounts;
SELECT avg(current_balance) as average FROM accounts;

-- how many account records are available --
SELECT count(account_id) FROM accounts;

-- count the non null customerr id --

SELECT count(distinct customer_id) FROM customers;

-- highest and lowest balance --
SELECT MIN(current_balance) AS LOWEST_BALANCE,MAX(current_balance) AS HIGHEST_BALANCE from accounts; 

-- SUMMARY OF accounts total account, types and names of types,toatl balance,min bal,max balance ,status wise accounts --
-- types of status , total no of accounnts base on it --
SELECT  status,COUNT(*) FROM accounts group by status;

-- total balance by account type --
SELECT account_type,COUNT(*) FROM accounts group by account_type;

-- NO OF transaction by transaction type --

SELECT DISTINCT txn_type,COUNT(*) FROM transactions group by txn_type;

-- TRANSACTION ANALYSIS BY CHANNEL --

SELECT COUNT(DISTINCT channel) AS no_of_channels FROM transactions;
-- no of chaneels used --

SELECT distinct channel,(count(*)) from transactions group by channel;

-- finding highest no of times a channel used --
SELECT distinct channel,count(*) as no_of_times from transactions group by channel order by no_of_times desc limit 1;

-- Find the number of unique customers in accounts --
SELECT DISTINCT customer_id FROM accounts;

-- Find the average transaction amount for each transaction type. --
SELECT DISTINCT txn_type,avg(amount) from transactions group by txn_type;

-- Display only channels having more than 500 transactions. --
SELECT channel,count(*) FROM transactions group by channel
having count(*)>500;

-- Find the highest transaction amount for each channel --
SELECT channel,max(amount) FROM transactions group by channel;

-- Find account types with an average balance greater than ₹75,000. --
SELECT account_type from accounts group by account_type having avg(current_balance)>75000;

-- Calculate total debit and credit amounts separately. --
SELECT  txn_type,sum(amount) FROM transactions group by txn_type;

-- Find the top five channels based on transaction value. --
SELECT channel,max(amount) from transactions group by channel order by channel desc limit 5;

-- Management wants to compare debit and credit transactions across different channels --
SELECT channel, txn_type, SUM(amount) AS total_amount
FROM transactions
GROUP BY channel, txn_type;

-- The CFO wants to see only account types having a total balance greater than ₹10 lakh. --
SELECT DISTINCT account_type from accounts GROUP BY account_type having sum(current_balance)>100000;

-- find active accounts and display only account types having more than 100 accounts --
SELECT account_type,count(*) from accounts WHERE status="active" group by account_type having count(*)>100;

-- 4. understand: TrustBank wants to classify account balances. --
SELECT
    account_id,
    current_balance,
    CASE
        WHEN current_balance >= 100000 THEN 'High Balance'
        WHEN current_balance >= 50000 THEN 'Medium Balance'
        ELSE 'Low Balance'
    END AS balance_category
FROM accounts;