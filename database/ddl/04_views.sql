-- Name: Allen | ID: 20251SEN101 | PDB: AL_PDB_20251SEN101
-- File: 04_views.sql - Task 6: Views

-- V1: Loan summary with balance remaining
CREATE OR REPLACE VIEW v_loan_summary AS
SELECT l.loan_id, m.member_name, d.district_name, t.loan_type_name,
  l.loan_amount, NVL(SUM(r.repayment_amount),0) AS total_repaid,
  l.loan_amount - NVL(SUM(r.repayment_amount),0) AS balance_remaining,
  l.status
FROM LOAN l
JOIN MEMBER m ON l.member_id = m.member_id
LEFT JOIN DISTRICT d ON m.district_id = d.district_id
JOIN LOAN_TYPE t ON l.loan_type_id = t.loan_type_id
LEFT JOIN REPAYMENT r ON l.loan_id = r.loan_id
GROUP BY l.loan_id, m.member_name, d.district_name, t.loan_type_name,
  l.loan_amount, l.status;

-- V2: Member totals
CREATE OR REPLACE VIEW v_member_totals AS
SELECT m.member_id, m.member_name,
  COUNT(l.loan_id) AS total_loans,
  NVL(SUM(l.loan_amount),0) AS total_borrowed
FROM MEMBER m
LEFT JOIN LOAN l ON m.member_id = l.member_id
GROUP BY m.member_id, m.member_name;

-- V3: District totals
CREATE OR REPLACE VIEW v_district_totals AS
SELECT d.district_name,
  COUNT(m.member_id) AS total_members,
  NVL(SUM(l.loan_amount),0) AS total_loans
FROM DISTRICT d
LEFT JOIN MEMBER m ON d.district_id = m.district_id
LEFT JOIN LOAN l ON m.member_id = l.member_id
GROUP BY d.district_name;

-- PROOF
SELECT view_name FROM user_views ORDER BY view_name;
