-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 01_window_functions.sql
-- Purpose: Window function analytics

-- 1. RANK() - Rank members by total loan amount
SELECT
    m.member_id,
    m.full_name,
    SUM(l.principal) AS total_loans,
    RANK() OVER (ORDER BY SUM(l.principal) DESC) AS loan_rank
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name;

-- 2. SUM() OVER() - Running total of repayments
SELECT
    r.repayment_id,
    r.loan_id,
    r.amount,
    SUM(r.amount) OVER (PARTITION BY r.loan_id ORDER BY r.payment_date) AS running_total
FROM repayments r
ORDER BY r.loan_id, r.payment_date;

-- 3. LAG() - Compare repayment with previous repayment
SELECT
    r.loan_id,
    r.payment_date,
    r.amount,
    LAG(r.amount) OVER (PARTITION BY r.loan_id ORDER BY r.payment_date) AS prev_amount,
    r.amount - LAG(r.amount) OVER (PARTITION BY r.loan_id ORDER BY r.payment_date) AS difference
FROM repayments r
ORDER BY r.loan_id, r.payment_date;

-- 4. ROW_NUMBER() - Latest loan per member
SELECT member_id, loan_id, principal, balance
FROM (
    SELECT
        l.member_id,
        l.loan_id,
        l.principal,
        l.balance,
        ROW_NUMBER() OVER (PARTITION BY l.member_id ORDER BY l.loan_date DESC) AS rn
    FROM loans l
)
WHERE rn = 1;
