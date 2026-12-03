-- ============================================================
-- Name: Allen
-- Student ID: 20251SEN101
-- PDB: AL_PDB_20251SEN101
-- File: 10_validation.sql - Task 9 + 10
-- Description: Final validation - counts, orphans, NULLs, balances
-- All checks must return 0 bad rows, except counts which must be 100-500
-- ============================================================

-- 1. ROW COUNTS - main tables must be 100-500
SELECT 'MEMBER' AS tbl, COUNT(*) AS rows_count FROM MEMBER UNION ALL
SELECT 'LOAN', COUNT(*) FROM LOAN UNION ALL
SELECT 'REPAYMENT', COUNT(*) FROM REPAYMENT UNION ALL
SELECT 'DISTRICT', COUNT(*) FROM DISTRICT UNION ALL
SELECT 'LOAN_TYPE', COUNT(*) FROM LOAN_TYPE;

-- 2. ORPHAN CHECK - 0 = PASS
SELECT COUNT(*) AS orphan_loans_no_member
FROM LOAN l LEFT JOIN MEMBER m ON l.member_id=m.member_id
WHERE m.member_id IS NULL;

SELECT COUNT(*) AS orphan_repayments_no_loan
FROM REPAYMENT r LEFT JOIN LOAN l ON r.loan_id=l.loan_id
WHERE l.loan_id IS NULL;

-- 3. NULL CHECK - 0 = PASS
SELECT COUNT(*) AS null_member_names FROM MEMBER WHERE member_name IS NULL;
SELECT COUNT(*) AS null_loan_amounts FROM LOAN WHERE loan_amount IS NULL;

-- 4. NEGATIVE / BAD VALUE CHECK - 0 = PASS
SELECT COUNT(*) AS bad_loan_amounts FROM LOAN WHERE loan_amount <= 0;
SELECT COUNT(*) AS bad_repayments FROM REPAYMENT WHERE repayment_amount <= 0;

-- 5. BALANCE CHECK - total_repaid must never exceed loan_amount by too much
-- Using view from 04_views.sql
SELECT COUNT(*) AS overpaid_loans
FROM v_loan_summary WHERE total_repaid > loan_amount + 100000;

-- 6. STATUS CHECK - only allowed values
SELECT COUNT(*) AS bad_status FROM LOAN
WHERE status NOT IN ('Pending','Approved','Rejected','Paid');

-- 7. SAMPLE OF FINAL DATA
SELECT * FROM v_loan_summary WHERE ROWNUM <= 10;
