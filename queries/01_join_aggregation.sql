-- Allen | 20251SEN101 | AL_PDB_20251SEN101
-- Q1: JOIN + GROUP BY + HAVING + ORDER BY + balance logic
-- Total borrowed, total repaid, balance per member
SELECT
  m.member_id,
  m.member_name,
  d.district_name,
  COUNT(l.loan_id) AS total_loans,
  SUM(l.loan_amount) AS total_borrowed,
  NVL(SUM(r.repayment_amount), 0) AS total_repaid,
  SUM(l.loan_amount) - NVL(SUM(r.repayment_amount), 0) AS balance_remaining
FROM MEMBER m
LEFT JOIN DISTRICT d ON m.district_id = d.district_id
LEFT JOIN LOAN l ON l.member_id = m.member_id
LEFT JOIN REPAYMENT r ON r.loan_id = l.loan_id
GROUP BY m.member_id, m.member_name, d.district_name
HAVING SUM(l.loan_amount) > 0
ORDER BY balance_remaining DESC;
