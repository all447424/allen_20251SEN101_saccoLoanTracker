-- Name: Allen | ID: 20251SEN101 | PDB: AL_PDB_20251SEN101
-- File: 06_clean.sql - Task 10: Clean staging data

-- Cleaned view: TRIM, UPPER first letter, remove duplicates, fix dates, drop bad amounts
CREATE OR REPLACE VIEW v_clean_staging AS
SELECT DISTINCT
  INITCAP(TRIM(raw_name)) AS clean_name,
  INITCAP(TRIM(raw_district)) AS clean_district,
  INITCAP(TRIM(raw_loan_type)) AS clean_loan_type,
  TO_NUMBER(raw_amount) AS clean_amount,
  TO_DATE(raw_date, 'YYYY-MM-DD') AS clean_date
FROM STG_MEMBER_LOAN
WHERE TRIM(raw_name) IS NOT NULL
  AND TRIM(raw_name) != ''
  AND TRIM(raw_district) IS NOT NULL
  AND REGEXP_LIKE(TRIM(raw_amount), '^[0-9]+$')
  AND TO_NUMBER(raw_amount) > 0;

-- PROOF: Show dirty vs clean counts
SELECT (SELECT COUNT(*) FROM STG_MEMBER_LOAN) AS dirty_rows,
       (SELECT COUNT(*) FROM v_clean_staging) AS clean_rows
FROM dual;
