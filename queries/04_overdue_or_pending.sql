-- Allen | 20251SEN101 | AL_PDB_20251SEN101
-- Q4: Pending loans older than 30 days
SELECT l.loan_id, m.member_name, l.loan_amount, l.application_date, l.status
FROM LOAN l
JOIN MEMBER m ON m.member_id = l.member_id
WHERE l.status = 'Pending'
AND l.application_date < SYSDATE - 30
ORDER BY l.application_date;
