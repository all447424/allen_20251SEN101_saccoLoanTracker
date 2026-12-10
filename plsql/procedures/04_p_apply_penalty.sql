-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 04_p_apply_penalty.sql
-- Purpose: Apply penalty for a late loan

CREATE OR REPLACE PROCEDURE p_apply_penalty (
    p_loan_id IN penalties.loan_id%TYPE,
    p_reason IN penalties.reason%TYPE
) IS
    v_balance loans.balance%TYPE;
    v_penalty penalties.amount%TYPE;
BEGIN
    IF p_loan_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20031, 'Loan ID is required.');
    END IF;

    SELECT balance INTO v_balance FROM loans WHERE loan_id = p_loan_id;

    IF v_balance <= 0 THEN
        RAISE_APPLICATION_ERROR(-20032, 'Loan is already fully repaid. No penalty.');
    END IF;

    -- Penalty = 5% of balance
    v_penalty := v_balance * 0.05;

    INSERT INTO penalties (loan_id, amount, penalty_date, reason, status)
    VALUES (p_loan_id, v_penalty, SYSDATE, NVL(p_reason, 'Late repayment'), 'UNPAID');

    DBMS_OUTPUT.PUT_LINE('Penalty applied: ' || v_penalty || ' for Loan ' || p_loan_id);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20033, 'Loan not found.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20034, 'Error applying penalty: ' || SQLERRM);
END p_apply_penalty;
/
SHOW ERRORS;
