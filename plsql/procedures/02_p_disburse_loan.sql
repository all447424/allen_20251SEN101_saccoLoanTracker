-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 02_p_disburse_loan.sql
-- Purpose: Disburse a loan if member is ACTIVE

CREATE OR REPLACE PROCEDURE p_disburse_loan (
    p_member_id IN loans.member_id%TYPE,
    p_principal IN loans.principal%TYPE,
    p_term_months IN loans.term_months%TYPE,
    o_loan_id OUT loans.loan_id%TYPE
) IS
    v_status members.status%TYPE;
    v_defaulted NUMBER;
BEGIN
    IF p_principal IS NULL OR p_principal <= 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Principal must be greater than 0.');
    END IF;

    SELECT status INTO v_status FROM members WHERE member_id = p_member_id;

    IF v_status <> 'ACTIVE' THEN
        RAISE_APPLICATION_ERROR(-20012, 'Member is not ACTIVE. Cannot disburse loan.');
    END IF;

    SELECT COUNT(*) INTO v_defaulted FROM loans
    WHERE member_id = p_member_id AND status = 'DEFAULTED';

    IF v_defaulted > 0 THEN
        RAISE_APPLICATION_ERROR(-20013, 'Member has a DEFAULTED loan. Cannot disburse.');
    END IF;

    INSERT INTO loans (member_id, principal, interest_rate, term_months, loan_date, due_date, balance, status)
    VALUES (p_member_id, p_principal, 12, p_term_months, SYSDATE, ADD_MONTHS(SYSDATE, p_term_months), p_principal, 'DISBURSED')
    RETURNING loan_id INTO o_loan_id;

    DBMS_OUTPUT.PUT_LINE('Loan disbursed. Loan ID = ' || o_loan_id);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20014, 'Member not found.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20015, 'Error disbursing loan: ' || SQLERRM);
END p_disburse_loan;
/
SHOW ERRORS;
