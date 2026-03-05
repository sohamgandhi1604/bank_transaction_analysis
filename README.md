# 🏦 Bank Customer Transaction Analysis — SQL Project

A data analysis project built using **PostgreSQL** to analyze customer transactions, account balances, and loan data for a fictional bank. The goal is to derive actionable business insights using real-world SQL techniques.

---

## 📌 Project Overview

| Detail | Info |
|--------|------|
| **Database** | PostgreSQL 18.3 |
| **Records** | 20 Customers · 30 Accounts · 66 Transactions · 15 Loans |
| **Skills Used** | JOINs, Subqueries, GROUP BY, CASE WHEN, Date Functions |

---

## 🗂️ Database Schema

```
customers      → customer_id, name, age, city, join_date
accounts       → account_id, customer_id, account_type, balance, opened_date
transactions   → txn_id, account_id, txn_date, txn_type, amount, description
loans          → loan_id, customer_id, loan_amount, emi, tenure_months, status
```

---

## 📊 Analysis Queries

| # | Query | Concept |
|---|-------|---------|
| 1 | Top 5 customers by total transaction value | JOIN, GROUP BY, ORDER BY |
| 2 | Monthly transaction trend for 2024 | DATE functions, CASE WHEN |
| 3 | Customers with both Savings and Current accounts | Subqueries |
| 4 | Average account balance by city | GROUP BY, AVG |
| 5 | Inactive customers (no transactions in 6 months) | LEFT JOIN, HAVING |
| 6 | Accounts with negative cash flow (debits > credits) | CASE WHEN, HAVING |
| 7 | Loan defaulter count and amount by city | JOIN, GROUP BY |
| 8 | High-value customers with balance > ₹1L and active loan | JOIN, WHERE |
| 9 | Month-over-month credit growth per customer | GROUP BY, DATE |
| 10 | Duplicate transaction detection (fraud flagging) | GROUP BY, HAVING |

---

## 🚀 How to Run

1. Install [PostgreSQL](https://www.postgresql.org/) or [Postgres.app](https://postgresapp.com/) (Mac)
2. Open terminal and connect:
   ```bash
   psql postgres
   ```
3. Create and connect to the database:
   ```sql
   CREATE DATABASE bank_analysis;
   \c bank_analysis
   ```
4. Run the project file:
   ```bash
   \i bank_analysis.sql
   ```

---

## 💡 Key Insights from the Data

- **Customer 15 (Manish Rao)** has the highest total transaction value — a prime candidate for wealth management products
- **3 customers** are inactive for over 6 months — opportunity for re-engagement campaigns
- **2 loan defaulters** identified across Mumbai and Delhi with ₹21L in defaulted loans
- **2 duplicate transactions** flagged — potential system error or fraud risk

---

## 👤 Author

**Soham Gandhi**  
Data Analytics Enthusiast | SQL · Power BI · Excel  
[GitHub](https://github.com/sohamgandhi1604)
