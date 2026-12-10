-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101
-- File: 03_p_record_repayment.sql
-- Purpose: Record repayment and update loan balance in one transaction

CREATE OR REPLACE PROCEDURE p_record_repayment (
    p_loan_id IN repayments.loan_id%TYPE,
    p_amount IN repayments.amount%TYPE,
    p_mode IN repayments.payment_mode%TYPE
) IS
    v_balance loans.balance%TYPE;
    v_new_balance loans.balance%TYPE;
BEGIN
    IF p_amount IS NULL OR p_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20021, 'Repayment amount must be greater than 0.');
    END IF;

    SELECT balance INTO v_balance FROM loans WHERE loan_id = p_loan_id FOR UPDATE;

    IF p_amount > v_balance THEN
        RAISE_APPLICATION_ERROR(-20022, 'Repayment amount cannot exceed balance. Balance = ' || v_balance);
    END IF;

    SAVEPOINT sp_repayment;

    INSERT INTO repayments (loan_id, amount, payment_date, payment_mode)
    VALUES (p_loan_id, p_amount, SYSDATE, NVL(p_mode, 'CASH'));

    v_new_balance := v_balance - p_amount;

    IF v_new_balance = 0 THEN
        UPDATE loans SET balance = 0, status = 'REPAID' WHERE loan_id = p_loan_id;
    ELSE
        UPDATE loans SET balance = v_new_balance WHERE loan_id = p_loan_id;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Repayment recorded. New balance = ' || v_new_balance);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20023, 'Loan not found.');
    WHEN OTHERS THEN
        ROLLBACK TO SAVEPOINT sp_repayment;
        RAISE_APPLICATION_ERROR(-20024, 'Error recording repayment: ' || SQLERRM);
END p_record_repayment;
/
SHOW ERRORS;
