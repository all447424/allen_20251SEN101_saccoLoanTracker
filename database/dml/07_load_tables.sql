-- Name: Allen | ID: 20251SEN101 | PDB: AL_PDB_20251SEN101
-- File: 07_load_tables.sql - Task 10: Load from staging + generate data

-- 1. Load districts and loan types (small lookup tables)
INSERT INTO DISTRICT (district_name) VALUES ('Kigali');
INSERT INTO DISTRICT (district_name) VALUES ('Musanze');
INSERT INTO DISTRICT (district_name) VALUES ('Huye');
INSERT INTO DISTRICT (district_name) VALUES ('Rubavu');
INSERT INTO DISTRICT (district_name) VALUES ('Rusizi');
INSERT INTO LOAN_TYPE (loan_type_name) VALUES ('Business');
INSERT INTO LOAN_TYPE (loan_type_name) VALUES ('School Fees');
INSERT INTO LOAN_TYPE (loan_type_name) VALUES ('Agriculture');
COMMIT;

-- 2. Generate 150 members using a loop - no typing 150 names
BEGIN
  FOR i IN 1..150 LOOP
    INSERT INTO MEMBER (member_name, district_id)
    VALUES ('Member ' || i, MOD(i, 5) + 1);
  END LOOP;
  COMMIT;
END;
/

-- 3. Generate 150 loans - one per member
BEGIN
  FOR i IN 1..150 LOOP
    INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
    VALUES (i, DATE '2025-01-01' + MOD(i, 300), MOD(i, 3) + 1, 100000 + (i * 5000), 10, CASE WHEN MOD(i, 3)=0 THEN 'Pending' WHEN MOD(i, 3)=1 THEN 'Approved' ELSE 'Paid' END);
  END LOOP;
  COMMIT;
END;
/

-- 4. Generate 200 repayments
BEGIN
  FOR i IN 1..200 LOOP
    INSERT INTO REPAYMENT (loan_id, repayment_date, repayment_amount)
    VALUES (MOD(i, 150) + 1, DATE '2025-02-01' + MOD(i, 200), 20000 + (MOD(i, 10) * 5000));
  END LOOP;
  COMMIT;
END;
/

-- PROOF: Row counts - must be 100-500 for main tables
SELECT 'DISTRICT' AS tbl, COUNT(*) AS rows_count FROM DISTRICT UNION ALL
SELECT 'MEMBER', COUNT(*) FROM MEMBER UNION ALL
SELECT 'LOAN_TYPE', COUNT(*) FROM LOAN_TYPE UNION ALL
SELECT 'LOAN', COUNT(*) FROM LOAN UNION ALL
SELECT 'REPAYMENT', COUNT(*) FROM REPAYMENT;
