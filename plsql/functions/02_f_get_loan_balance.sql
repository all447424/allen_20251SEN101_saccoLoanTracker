-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 02_f_get_loan_balance.sql
-- Purpose: Return remaining balance for a loan

CREATE OR REPLACE FUNCTION f_get_loan_balance (
    p_loan_id IN loans.loan_id%TYPE
) RETURN loans.balance%TYPE IS
    v_balance loans.balance%TYPE;
BEGIN
    SELECT balance INTO v_balance FROM loans WHERE loan_id = p_loan_id;
    RETURN v_balance;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20111, 'Loan not found.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20112, 'Error getting balance: ' || SQLERRM);
END f_get_loan_balance;
/
SHOW ERRORS;
