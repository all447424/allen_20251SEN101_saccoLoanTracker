-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 01_p_register_member.sql
-- Purpose: Register a new SACCO member with validation

CREATE OR REPLACE PROCEDURE p_register_member (
    p_full_name   IN members.full_name%TYPE,
    p_national_id IN members.national_id%TYPE,
    p_phone       IN members.phone%TYPE,
    p_email       IN members.email%TYPE,
    o_member_id   OUT members.member_id%TYPE
) IS
    e_duplicate EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_duplicate, -00001);
BEGIN
    -- Validate required fields
    IF p_full_name IS NULL OR p_national_id IS NULL OR p_phone IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Full name, National ID and Phone are required.');
    END IF;

    INSERT INTO members (full_name, national_id, phone, email, status)
    VALUES (p_full_name, p_national_id, p_phone, p_email, 'ACTIVE')
    RETURNING member_id INTO o_member_id;

    DBMS_OUTPUT.PUT_LINE('Member registered. ID = ' || o_member_id);

EXCEPTION
    WHEN e_duplicate THEN
        RAISE_APPLICATION_ERROR(-20002, 'Member with this National ID or Phone already exists.');
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20003, 'Invalid input value. Check data type / length.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20004, 'Unexpected error: ' || SQLERRM);
END p_register_member;
/
SHOW ERRORS;
