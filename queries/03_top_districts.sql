-- Allen | 20251SEN101 | AL_PDB_20251SEN101
-- Q3: Top districts by total loans, using view
SELECT district_name, COUNT(*) AS members, SUM(total_borrowed) AS total
FROM v_member_totals m
JOIN MEMBER mem ON mem.member_id = m.member_id
JOIN DISTRICT d ON d.district_id = mem.district_id
GROUP BY district_name
ORDER BY total DESC;
