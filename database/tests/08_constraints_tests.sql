-- ============================================================
-- Name: Allen
-- Student ID: 20251SEN101
-- PDB: AL_PDB_20251SEN101
-- File: 08_constraint_tests.sql - Task 7
-- Description: Try to break every constraint. Each test MUST FAIL
--              with ORA- error. That proves the constraint works.
-- Run with: SET SERVEROUTPUT ON
-- ============================================================
SET SERVEROUTPUT ON;

-- TEST 1: PK - duplicate district_id
BEGIN
  INSERT INTO DISTRICT (district_id, district_name) VALUES (1, 'Test Dup');
  DBMS_OUTPUT.PUT_LINE('TEST 1 FAIL: PK did not block duplicate');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 1 PASS: PK blocked duplicate - ' || SQLERRM);
  ROLLBACK;
END;
/

-- TEST 2: UNIQUE - duplicate district_name
BEGIN
  INSERT INTO DISTRICT (district_name) VALUES ('Kigali');
  DBMS_OUTPUT.PUT_LINE('TEST 2 FAIL: UQ did not block duplicate');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 2 PASS: UQ blocked duplicate - ' || SQLERRM);
  ROLLBACK;
END;
/

-- TEST 3: FK - loan with member that does not exist
BEGIN
  INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
  VALUES (99999, SYSDATE, 1, 100000, 10, 'Pending');
  DBMS_OUTPUT.PUT_LINE('TEST 3 FAIL: FK did not block bad member');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 3 PASS: FK blocked bad member - ' || SQLERRM);
  ROLLBACK;
END;
/

-- TEST 4: CHECK - loan_amount must be > 0
BEGIN
  INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
  VALUES (1, SYSDATE, 1, -5000, 10, 'Pending');
  DBMS_OUTPUT.PUT_LINE('TEST 4 FAIL: CHECK did not block negative amount');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 4 PASS: CHECK blocked negative amount - ' || SQLERRM);
  ROLLBACK;
END;
/

-- TEST 5: CHECK - status must be in list
BEGIN
  INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
  VALUES (1, SYSDATE, 1, 100000, 10, 'FakeStatus');
  DBMS_OUTPUT.PUT_LINE('TEST 5 FAIL: CHECK did not block bad status');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 5 PASS: CHECK blocked bad status - ' || SQLERRM);
  ROLLBACK;
END;
/

-- TEST 6: NOT NULL - member_name cannot be NULL
BEGIN
  INSERT INTO MEMBER (member_name, district_id) VALUES (NULL, 1);
  DBMS_OUTPUT.PUT_LINE('TEST 6 FAIL: NOT NULL did not block NULL name');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 6 PASS: NOT NULL blocked NULL name - ' || SQLERRM);
  ROLLBACK;
END;
/

-- TEST 7: CHECK - repayment_amount must be > 0
BEGIN
  INSERT INTO REPAYMENT (loan_id, repayment_date, repayment_amount)
  VALUES (1, SYSDATE, 0);
  DBMS_OUTPUT.PUT_LINE('TEST 7 FAIL: CHECK did not block 0 repayment');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 7 PASS: CHECK blocked 0 repayment - ' || SQLERRM);
  ROLLBACK;
END;
/
