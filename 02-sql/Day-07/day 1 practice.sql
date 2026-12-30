SHOW DATABASES;
USE trustbank;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE transactions;
SELECT * FROM branches;
SELECT * FROM customers LIMIT 10;
SELECT * FROM accounts LIMIT 10;
SELECT * FROM transactions LIMIT 20;
SELECT * FROM loans LIMIT 10;
SELECT COUNT(*) FROM transactions;
SELECT * FROM accounts
WHERE customer_id = 'C00001';
SELECT DISTINCT channel FROM transactions;
DESCRIBE transactions;
SELECT * FROM loans LIMIT 1;
SELECT * FROM branches;