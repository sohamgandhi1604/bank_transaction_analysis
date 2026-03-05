-- ============================================================
--  BANK CUSTOMER TRANSACTION ANALYSIS - SQL PROJECT
--  Author: Soham Gandhi
--  Description: Analysis of customer transactions, accounts,
--               and loan data for a fictional bank.
-- ============================================================


-- ============================================================
--  SECTION 1: CREATE TABLES
-- ============================================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(100),
    age         INT,
    city        VARCHAR(50),
    join_date   DATE
);

CREATE TABLE accounts (
    account_id   INT PRIMARY KEY,
    customer_id  INT REFERENCES customers(customer_id),
    account_type VARCHAR(20),   -- 'Savings', 'Current', 'Loan'
    balance      DECIMAL(12,2),
    opened_date  DATE
);

CREATE TABLE transactions (
    txn_id      INT PRIMARY KEY,
    account_id  INT REFERENCES accounts(account_id),
    txn_date    DATE,
    txn_type    VARCHAR(10),    -- 'Credit' or 'Debit'
    amount      DECIMAL(10,2),
    description VARCHAR(100)
);

CREATE TABLE loans (
    loan_id       INT PRIMARY KEY,
    customer_id   INT REFERENCES customers(customer_id),
    loan_amount   DECIMAL(12,2),
    emi           DECIMAL(10,2),
    tenure_months INT,
    status        VARCHAR(20)   -- 'Active', 'Closed', 'Defaulted'
);


-- ============================================================
--  SECTION 2: INSERT SAMPLE DATA
-- ============================================================

-- Customers (20 records)
INSERT INTO customers VALUES
(1,  'Aarav Mehta',     28, 'Mumbai',    '2020-01-15'),
(2,  'Sneha Patil',     34, 'Pune',      '2019-06-22'),
(3,  'Ravi Kumar',      45, 'Delhi',     '2018-03-10'),
(4,  'Priya Sharma',    29, 'Bangalore', '2021-07-05'),
(5,  'Karan Singh',     52, 'Mumbai',    '2017-11-18'),
(6,  'Anita Desai',     38, 'Hyderabad', '2020-09-30'),
(7,  'Rohit Verma',     26, 'Chennai',   '2022-02-14'),
(8,  'Deepika Nair',    41, 'Pune',      '2016-08-25'),
(9,  'Amit Joshi',      33, 'Delhi',     '2021-04-12'),
(10, 'Kavya Reddy',     27, 'Bangalore', '2022-10-01'),
(11, 'Suresh Iyer',     48, 'Chennai',   '2015-05-20'),
(12, 'Neha Gupta',      31, 'Mumbai',    '2020-12-11'),
(13, 'Vikas Tiwari',    39, 'Delhi',     '2019-03-07'),
(14, 'Pooja Bhat',      24, 'Hyderabad', '2023-01-19'),
(15, 'Manish Rao',      55, 'Mumbai',    '2014-07-30'),
(16, 'Ritika Jain',     36, 'Pune',      '2018-10-05'),
(17, 'Sanjay Dubey',    43, 'Bangalore', '2017-02-28'),
(18, 'Anjali Mishra',   30, 'Chennai',   '2021-11-22'),
(19, 'Nikhil Pandey',   25, 'Delhi',     '2023-05-15'),
(20, 'Swati Kulkarni',  47, 'Mumbai',    '2016-04-09');

-- Accounts (30 records)
INSERT INTO accounts VALUES
(101, 1,  'Savings', 150000.00, '2020-01-15'),
(102, 1,  'Current', 320000.00, '2020-06-01'),
(103, 2,  'Savings',  85000.00, '2019-06-22'),
(104, 3,  'Savings', 210000.00, '2018-03-10'),
(105, 3,  'Current', 540000.00, '2018-03-10'),
(106, 4,  'Savings',  60000.00, '2021-07-05'),
(107, 5,  'Savings', 980000.00, '2017-11-18'),
(108, 5,  'Current',1200000.00, '2017-11-18'),
(109, 6,  'Savings', 125000.00, '2020-09-30'),
(110, 7,  'Savings',  45000.00, '2022-02-14'),
(111, 8,  'Savings', 375000.00, '2016-08-25'),
(112, 8,  'Current', 620000.00, '2016-08-25'),
(113, 9,  'Savings',  95000.00, '2021-04-12'),
(114, 10, 'Savings',  30000.00, '2022-10-01'),
(115, 11, 'Savings', 450000.00, '2015-05-20'),
(116, 11, 'Current', 800000.00, '2015-05-20'),
(117, 12, 'Savings', 110000.00, '2020-12-11'),
(118, 13, 'Savings', 230000.00, '2019-03-07'),
(119, 13, 'Current', 470000.00, '2019-03-07'),
(120, 14, 'Savings',  20000.00, '2023-01-19'),
(121, 15, 'Savings',1500000.00, '2014-07-30'),
(122, 15, 'Current',2200000.00, '2014-07-30'),
(123, 16, 'Savings', 195000.00, '2018-10-05'),
(124, 17, 'Savings', 340000.00, '2017-02-28'),
(125, 17, 'Current', 560000.00, '2017-02-28'),
(126, 18, 'Savings',  75000.00, '2021-11-22'),
(127, 19, 'Savings',  15000.00, '2023-05-15'),
(128, 20, 'Savings', 410000.00, '2016-04-09'),
(129, 20, 'Current', 730000.00, '2016-04-09'),
(130, 6,  'Current', 280000.00, '2021-03-15');

-- Transactions (60 records)
INSERT INTO transactions VALUES
(1001, 101, '2024-01-05', 'Credit', 50000.00, 'Salary'),
(1002, 101, '2024-01-12', 'Debit',  12000.00, 'Rent'),
(1003, 101, '2024-02-05', 'Credit', 50000.00, 'Salary'),
(1004, 101, '2024-02-18', 'Debit',   8500.00, 'Shopping'),
(1005, 102, '2024-01-08', 'Credit',200000.00, 'Business Income'),
(1006, 102, '2024-01-20', 'Debit',  75000.00, 'Vendor Payment'),
(1007, 103, '2024-01-10', 'Credit', 35000.00, 'Salary'),
(1008, 103, '2024-01-25', 'Debit',  10000.00, 'Utilities'),
(1009, 103, '2024-02-10', 'Credit', 35000.00, 'Salary'),
(1010, 104, '2024-01-03', 'Credit', 80000.00, 'Salary'),
(1011, 104, '2024-01-15', 'Debit',  30000.00, 'EMI'),
(1012, 104, '2024-02-03', 'Credit', 80000.00, 'Salary'),
(1013, 104, '2024-02-15', 'Debit',  30000.00, 'EMI'),
(1014, 105, '2024-01-07', 'Credit',500000.00, 'Client Payment'),
(1015, 105, '2024-01-22', 'Debit', 200000.00, 'Supplier Payment'),
(1016, 107, '2024-01-05', 'Credit',150000.00, 'Salary'),
(1017, 107, '2024-01-18', 'Debit',  50000.00, 'Investment'),
(1018, 107, '2024-02-05', 'Credit',150000.00, 'Salary'),
(1019, 108, '2024-01-10', 'Credit',800000.00, 'Business Revenue'),
(1020, 108, '2024-01-28', 'Debit', 600000.00, 'Business Expense'),
(1021, 109, '2024-01-06', 'Credit', 45000.00, 'Salary'),
(1022, 109, '2024-01-20', 'Debit',  15000.00, 'Groceries'),
(1023, 109, '2024-02-06', 'Credit', 45000.00, 'Salary'),
(1024, 110, '2024-01-09', 'Credit', 30000.00, 'Salary'),
(1025, 110, '2024-01-23', 'Debit',  18000.00, 'Rent'),
(1026, 111, '2024-01-04', 'Credit', 90000.00, 'Salary'),
(1027, 111, '2024-01-17', 'Debit',  40000.00, 'Car EMI'),
(1028, 111, '2024-02-04', 'Credit', 90000.00, 'Salary'),
(1029, 112, '2024-01-11', 'Credit',350000.00, 'Client Payment'),
(1030, 112, '2024-01-26', 'Debit', 180000.00, 'Office Rent'),
(1031, 113, '2024-01-08', 'Credit', 55000.00, 'Salary'),
(1032, 113, '2024-01-22', 'Debit',  20000.00, 'Shopping'),
(1033, 114, '2024-01-13', 'Credit', 28000.00, 'Salary'),
(1034, 114, '2024-01-27', 'Debit',  12000.00, 'Rent'),
(1035, 115, '2024-01-05', 'Credit',120000.00, 'Pension'),
(1036, 115, '2024-01-19', 'Debit',  60000.00, 'Medical'),
(1037, 115, '2024-02-05', 'Credit',120000.00, 'Pension'),
(1038, 116, '2024-01-08', 'Credit',600000.00, 'Business Income'),
(1039, 116, '2024-01-23', 'Debit', 400000.00, 'Business Expense'),
(1040, 117, '2024-01-06', 'Credit', 42000.00, 'Salary'),
(1041, 117, '2024-01-20', 'Debit',  16000.00, 'Utilities'),
(1042, 118, '2024-01-09', 'Credit', 70000.00, 'Salary'),
(1043, 118, '2024-01-24', 'Debit',  25000.00, 'EMI'),
(1044, 119, '2024-01-12', 'Credit',300000.00, 'Client Payment'),
(1045, 119, '2024-01-28', 'Debit', 150000.00, 'Vendor Payment'),
(1046, 121, '2024-01-05', 'Credit',200000.00, 'Business Income'),
(1047, 121, '2024-01-15', 'Debit',  80000.00, 'Investment'),
(1048, 121, '2024-02-05', 'Credit',200000.00, 'Business Income'),
(1049, 122, '2024-01-08', 'Credit',1500000.00,'Large Contract'),
(1050, 122, '2024-01-22', 'Debit', 900000.00, 'Business Expense'),
(1051, 123, '2024-01-07', 'Credit', 65000.00, 'Salary'),
(1052, 123, '2024-01-21', 'Debit',  22000.00, 'Shopping'),
(1053, 124, '2024-01-10', 'Credit', 85000.00, 'Salary'),
(1054, 124, '2024-01-25', 'Debit',  35000.00, 'Home EMI'),
(1055, 125, '2024-01-13', 'Credit',400000.00, 'Client Payment'),
(1056, 125, '2024-01-29', 'Debit', 250000.00, 'Supplier Payment'),
(1057, 126, '2024-01-06', 'Credit', 38000.00, 'Salary'),
(1058, 126, '2024-01-20', 'Debit',  14000.00, 'Groceries'),
(1059, 128, '2024-01-08', 'Credit', 95000.00, 'Salary'),
(1060, 128, '2024-01-22', 'Debit',  45000.00, 'Investment'),
-- Older transactions (for inactive customer detection)
(1061, 106, '2023-06-10', 'Credit', 40000.00, 'Salary'),
(1062, 106, '2023-06-25', 'Debit',  15000.00, 'Rent'),
(1063, 120, '2023-07-14', 'Credit', 25000.00, 'Salary'),
(1064, 127, '2023-05-20', 'Credit', 22000.00, 'Salary'),
-- Duplicate transactions (for fraud detection query)
(1065, 113, '2024-01-08', 'Credit', 55000.00, 'Salary'),
(1066, 101, '2024-01-05', 'Credit', 50000.00, 'Salary');

-- Loans (15 records)
INSERT INTO loans VALUES
(201, 1,  500000.00,  12000.00, 48, 'Active'),
(202, 3,  1000000.00, 22000.00, 60, 'Active'),
(203, 4,  300000.00,  8500.00,  36, 'Active'),
(204, 5,  2000000.00, 45000.00, 60, 'Closed'),
(205, 6,  400000.00,  10000.00, 48, 'Active'),
(206, 8,  750000.00,  18000.00, 60, 'Closed'),
(207, 9,  250000.00,   7000.00, 36, 'Active'),
(208, 11, 1500000.00, 32000.00, 60, 'Active'),
(209, 13, 600000.00,  14000.00, 48, 'Defaulted'),
(210, 15, 5000000.00, 95000.00, 60, 'Active'),
(211, 16, 350000.00,   9500.00, 36, 'Closed'),
(212, 17, 800000.00,  19000.00, 48, 'Active'),
(213, 18, 200000.00,   6000.00, 36, 'Active'),
(214, 19, 150000.00,   5000.00, 36, 'Active'),
(215, 20, 1200000.00, 26000.00, 60, 'Defaulted');


-- ============================================================
--  SECTION 3: ANALYSIS QUERIES
-- ============================================================

-- Query 1: Top 5 customers by total transaction value
-- Shows who the most financially active customers are
SELECT
    c.customer_id,
    c.name,
    c.city,
    SUM(t.amount) AS total_transaction_value
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_transaction_value DESC
LIMIT 5;


-- Query 2: Monthly transaction trend for 2024
-- Helps identify peak and low activity months
SELECT
    TO_CHAR(txn_date, 'YYYY-MM') AS month,
    COUNT(*)                      AS total_transactions,
    SUM(amount)                   AS total_amount,
    SUM(CASE WHEN txn_type = 'Credit' THEN amount ELSE 0 END) AS total_credits,
    SUM(CASE WHEN txn_type = 'Debit'  THEN amount ELSE 0 END) AS total_debits
FROM transactions
WHERE txn_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY TO_CHAR(txn_date, 'YYYY-MM')
ORDER BY month;


-- Query 3: Customers who have both a Savings and a Current account
-- Identifies high-value multi-product customers
SELECT
    c.customer_id,
    c.name,
    c.city
FROM customers c
WHERE c.customer_id IN (
    SELECT customer_id FROM accounts WHERE account_type = 'Savings'
)
AND c.customer_id IN (
    SELECT customer_id FROM accounts WHERE account_type = 'Current'
);


-- Query 4: Average account balance by city
-- Useful for regional financial health analysis
SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(AVG(a.balance), 2)      AS avg_balance,
    SUM(a.balance)                AS total_deposits
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.city
ORDER BY avg_balance DESC;


-- Query 5: Inactive customers (no transactions in last 6 months)
-- Useful for customer retention and re-engagement campaigns
SELECT
    c.customer_id,
    c.name,
    c.city,
    MAX(t.txn_date) AS last_transaction_date
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
LEFT JOIN transactions t ON a.account_id = t.account_id
GROUP BY c.customer_id, c.name, c.city
HAVING MAX(t.txn_date) < CURRENT_DATE - INTERVAL '6 months'
    OR MAX(t.txn_date) IS NULL
ORDER BY last_transaction_date;


-- Query 6: Accounts where total debits exceed total credits (negative cash flow)
-- Flags accounts that may be at financial risk
SELECT
    a.account_id,
    c.name,
    a.account_type,
    SUM(CASE WHEN t.txn_type = 'Credit' THEN t.amount ELSE 0 END) AS total_credits,
    SUM(CASE WHEN t.txn_type = 'Debit'  THEN t.amount ELSE 0 END) AS total_debits,
    SUM(CASE WHEN t.txn_type = 'Credit' THEN t.amount ELSE -t.amount END) AS net_flow
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id, c.name, a.account_type
HAVING SUM(CASE WHEN t.txn_type = 'Debit' THEN t.amount ELSE 0 END) >
       SUM(CASE WHEN t.txn_type = 'Credit' THEN t.amount ELSE 0 END)
ORDER BY net_flow;


-- Query 7: Loan defaulter count and total defaulted amount
-- Critical for bank risk management reporting
SELECT
    c.city,
    COUNT(l.loan_id)       AS total_defaulters,
    SUM(l.loan_amount)     AS total_defaulted_amount,
    ROUND(AVG(l.loan_amount), 2) AS avg_defaulted_loan
FROM loans l
JOIN customers c ON l.customer_id = c.customer_id
WHERE l.status = 'Defaulted'
GROUP BY c.city
ORDER BY total_defaulters DESC;


-- Query 8: High-value customers (balance > 1 Lakh AND active loan)
-- Ideal targets for premium banking products / cross-selling
SELECT
    c.customer_id,
    c.name,
    c.city,
    a.balance,
    l.loan_amount,
    l.status AS loan_status
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN loans l    ON c.customer_id = l.customer_id
WHERE a.balance > 100000
  AND l.status = 'Active'
ORDER BY a.balance DESC;


-- Query 9: Month-over-month credit growth per customer in 2024
-- Tracks earning/income trends for each customer
SELECT
    c.name,
    TO_CHAR(t.txn_date, 'YYYY-MM') AS month,
    SUM(t.amount) AS monthly_credits
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
WHERE t.txn_type = 'Credit'
  AND t.txn_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY c.name, TO_CHAR(t.txn_date, 'YYYY-MM')
ORDER BY c.name, month;


-- Query 10: Detect duplicate transactions (same account, amount, date)
-- Flags potential fraud or system errors
SELECT
    account_id,
    txn_date,
    amount,
    txn_type,
    description,
    COUNT(*) AS duplicate_count
FROM transactions
GROUP BY account_id, txn_date, amount, txn_type, description
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;
