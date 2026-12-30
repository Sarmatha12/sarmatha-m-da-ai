-- find the accounts that all are not closed --
SELECT DISTINCT status FROM accounts;
SELECT * FROM accounts WHERE status IN("Active","Dormant"); -- not closed --
SELECT * FROM accounts WHERE status <> 'closed';
SELECT * FROM accounts WHERE not status = 'closed';

-- active account and savings orr current account --
SELECT * FROM accounts WHERE status='Active' and (account_type='savings' or account_type='current');
-- cus from chennai,cbe,madurai (or) --
-- acc with balance 25k to 1l between --
SELECT * FROM accounts WHERE current_balance BETWEEN 25000 and 100000
ORDER BY current_balance asc;

-- find the transactions during 2025  between use apnnanum--
SELECT * FROM transactions;

SELECT * FROM transactions WHERE txn_datetime>="2025-01-01" and txn_datetime<="2025-12-31";

-- customer name with starts A AT FIRST NAME --

SELECT * FROM customers WHERE first_name like "A%";

-- names containing raj ---
SELECT * FROM customers WHERE first_name like "%raj%" or last_name like "%raj%";

SELECT * FROM customers WHERE first_name like "%Kumar%" or last_name like "%Kumar%";

SELECT * FROM customers WHERE first_name like "_____"

