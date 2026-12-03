-- ============================================================
-- Name: Allen
-- Student ID: 20251SEN101
-- PDB: AL_PDB_20251SEN101
-- File: 09_cascade_tests.sql - Task 8
-- Description: Prove all 3 delete rules: CASCADE, SET NULL, NO ACTION
-- ============================================================
SET SERVEROUTPUT ON;

-- SETUP: Create test data that we will delete
INSERT INTO DISTRICT (district_name) VALUES ('TestDistrict');
INSERT INTO MEMBER (member_name, district_id)
VALUES ('TestMember', (SELECT district_id FROM DISTRICT WHERE district_name='TestDistrict'));
INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
VALUES ((SELECT member_id FROM MEMBER WHERE member_name='TestMember'), SYSDATE, 1, 100000, 10, 'Approved');
INSERT INTO REPAYMENT (loan_id, repayment_date, repayment_amount)
VALUES ((SELECT loan_id FROM LOAN WHERE member_id=(SELECT member_id FROM MEMBER WHERE member_name='TestMember')), SYSDATE, 20000);
COMMIT;

-- TEST 1: ON DELETE CASCADE - Delete LOAN, REPAYMENT must disappear too
SELECT COUNT(*) AS repay_before FROM REPAYMENT
WHERE loan_id = (SELECT loan_id FROM LOAN WHERE member_id=(SELECT member_id FROM MEMBER WHERE member_name='TestMember'));

DELETE FROM LOAN WHERE member_id=(SELECT member_id FROM MEMBER WHERE member_name='TestMember');
COMMIT;

SELECT COUNT(*) AS repay_after_cascade FROM REPAYMENT
WHERE loan_id = (SELECT loan_id FROM LOAN WHERE member_id=(SELECT member_id FROM MEMBER WHERE member_name='TestMember'));
-- repay_after_cascade must be 0 = CASCADE PASS

-- TEST 2: ON DELETE SET NULL - Delete DISTRICT, MEMBER stays but district_id = NULL
DELETE FROM DISTRICT WHERE district_name='TestDistrict';
COMMIT;

SELECT member_name, district_id AS district_after_delete
FROM MEMBER WHERE member_name='TestMember';
-- district_id must be NULL = SET NULL PASS, member still exists

-- TEST 3: NO ACTION - Try to delete MEMBER who still has a LOAN, must FAIL
-- Create a new loan for TestMember first
INSERT INTO LOAN (member_id, application_date, loan_type_id, loan_amount, interest_rate, status)
VALUES ((SELECT member_id FROM MEMBER WHERE member_name='TestMember'), SYSDATE, 1, 50000, 10, 'Pending');
COMMIT;

BEGIN
  DELETE FROM MEMBER WHERE member_name='TestMember';
  DBMS_OUTPUT.PUT_LINE('TEST 3 FAIL: NO ACTION did not block delete');
  ROLLBACK;
EXCEPTION WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('TEST 3 PASS: NO ACTION blocked delete - ' || SQLERRM);
  ROLLBACK;
END;
/

-- CLEANUP test data
DELETE FROM LOAN WHERE member_id=(SELECT member_id FROM MEMBER WHERE member_name='TestMember');
DELETE FROM MEMBER WHERE member_name='TestMember';
COMMIT;
