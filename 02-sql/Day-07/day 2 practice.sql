SELECT * FROM customers; -- TO Select all columns --

SELECT customers.customer_id AS c_id,First_name,last_name FROM customers; -- to retrieve specific column from a table --

SELECT * FROM customers LIMIT 10; -- to retrieve unique value from a city --

SELECT COUNT(DISTINCT city) FROM customers ; -- unique finding and thier count --

SELECT * FROM customers LIMIT 10
offset 10;

SELECT * FROM accounts; -- to find the all colum in accounts --

SELECT CITY,COUNT(city) FROM customers GROUP BY CITY ;

SELECT * FROM accounts WHERE account_type="Savings" and status="Active";

SHOW DATABASES;
USE trustbank;
SELECT * FROM branches; -- select all branches --

SELECT customers.customer_id,first_name,city FROM customers; -- display cus_id,first name and city from cus --

SELECT * FROM customers WHERE city="Coimbatore"; -- customers in cbe--

SELECT * FROM accounts WHERE status="Active"; -- finding active accounts --

SELECT * FROM accounts WHERE account_type="Fixed deposit";  -- fixed deposit accounts --

SELECT * FROM accounts WHERE current_balance>="100000"; -- accounts with bal above 100000 --

SELECT * FROM accounts 
ORDER BY current_balance DESC
 LIMIT 5;                       -- five highest account balances --
 
 SELECT * FROM customers where phone="null";  -- phone number is missing --
 
 SELECT DISTINCT account_type FROM accounts;  -- distinct account type --
 
 SELECT * FROM transactions WHERE txn_type="debit" and amount>"5000"; -- find debit transactions above 5000 --