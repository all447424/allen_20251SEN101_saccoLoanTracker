-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 03_f_check_eligibility.sql
-- Purpose: Return YES/NO if member can get a loan

CREATE OR REPLACE FUNCTION f_check_eligibility (
    p_member_id IN members.member_id%TYPE
) RETURN VARCHAR2 IS
    v_status members.status%TYPE;
    v_defaulted NUMBER;
BEGIN
    SELECT status INTO v_status FROM members WHERE member_id = p_member_id;

    IF v_status <> 'ACTIVE' THEN
        RETURN 'NO';
    END IF;

    SELECT COUNT(*) INTO v_defaulted FROM loans
    WHERE member_id = p_member_id AND status = 'DEFAULTED';

    IF v_defaulted > 0 THEN
        RETURN 'NO';
    ELSE
        RETURN 'YES';
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20121, 'Member not found.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20122, 'Error checking eligibility: ' || SQLERRM);
END f_check_eligibility;
/
SHOW ERRORS;
