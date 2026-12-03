-- SACCO Loan Tracker - Queries
-- Task 5: Oracle Version

-- Q1: Show all members with their district
SELECT m.member_id, m.member_name, d.district_name
FROM MEMBER m
JOIN DISTRICT d ON m.district_id = d.district_id
ORDER BY m.member_id;

-- Q2: Show all loans with member name, loan type, amount and status
SELECT l.loan_id, m.member_name, t.loan_type_name, l.loan_amount, l.interest_rate, l.status, l.application_date
FROM LOAN l
JOIN MEMBER m ON l.member_id = m.member_id
JOIN LOAN_TYPE t ON l.loan_type_id = t.loan_type_id
ORDER BY l.loan_id;

-- Q3: Show all repayments with member name
SELECT r.repayment_id, m.member_name, r.repayment_date, r.repayment_amount
FROM REPAYMENT r
JOIN LOAN l ON r.loan_id = l.loan_id
JOIN MEMBER m ON l.member_id = m.member_id
ORDER BY r.repayment_date;

-- Q4: Total repaid per loan
SELECT l.loan_id, m.member_name, l.loan_amount AS loan_amount, NVL(SUM(r.repayment_amount), 0) AS total_repaid
FROM LOAN l
JOIN MEMBER m ON l.member_id = m.member_id
LEFT JOIN REPAYMENT r ON l.loan_id = r.loan_id
GROUP BY l.loan_id, m.member_name, l.loan_amount
ORDER BY l.loan_id;

-- Q5: Remaining balance per loan (Loan Amount - Total Repaid)
SELECT l.loan_id, m.member_name, l.loan_amount - NVL(SUM(r.repayment_amount), 0) AS balance_remaining
FROM LOAN l
JOIN MEMBER m ON l.member_id = m.member_id
LEFT JOIN REPAYMENT r ON l.loan_id = r.loan_id
GROUP BY l.loan_id, m.member_name, l.loan_amount
ORDER BY l.loan_id;

-- Q6: Show only Pending loans
SELECT l.loan_id, m.member_name, t.loan_type_name, l.loan_amount
FROM LOAN l
JOIN MEMBER m ON l.member_id = m.member_id
JOIN LOAN_TYPE t ON l.loan_type_id = t.loan_type_id
WHERE l.status = 'Pending';

-- Q7: Total loan amount per district
SELECT d.district_name, SUM(l.loan_amount) AS total_loans
FROM LOAN l
JOIN MEMBER m ON l.member_id = m.member_id
JOIN DISTRICT d ON m.district_id = d.district_id
GROUP BY d.district_name
ORDER BY total_loans DESC;

-- Q8: Count members per district
SELECT d.district_name, COUNT(m.member_id) AS total_members
FROM DISTRICT d
LEFT JOIN MEMBER m ON d.district_id = m.district_id
GROUP BY d.district_name;
