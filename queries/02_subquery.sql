-- Allen | 20251SEN101 | AL_PDB_20251SEN101
-- Q2: Subquery / IN / EXISTS - Members who have never repaid
SELECT member_id, member_name
FROM MEMBER m
WHERE NOT EXISTS (
  SELECT 1 FROM LOAN l
  JOIN REPAYMENT r ON r.loan_id = l.loan_id
  WHERE l.member_id = m.member_id
)
ORDER BY member_name;
