# Phase V - PL/SQL Development
## SACCO Loan Tracker

-- Name: Allen
-- Student ID: 20251SEN101
-- Group: C
-- Project: SACCO Loan Tracker
-- PDB: AL_PDB_20251SEN101

### Tables Used (from Phase IV)
MEMBERS, SAVINGS, LOANS, REPAYMENTS, PENALTIES

---

### 1. Which business problem does each procedure/function solve, and why is that logic in the database rather than in the application?

- p_register_member: Adds a new SACCO member with validation. It is in the database so no application can insert a member without national_id, phone and status check.
- p_disburse_loan: Gives a loan only if member is eligible and ACTIVE. It is in the database so the balance, status and eligibility are checked in one transaction.
- p_record_repayment: Records a repayment and reduces loan balance. It is in the database so repayment + balance update succeed or fail together.
- p_apply_penalty: Applies penalty for late loans. It is in the database so the rule is the same for every user.
- f_calc_interest: Calculates interest = principal * rate * term / 12 / 100. Centralised so all loans use same formula.
- f_get_loan_balance: Returns remaining balance for a loan. Used by reports and by repayment procedure.
- f_check_eligibility: Returns YES/NO if member can get a loan. Checks status = ACTIVE and no DEFAULTED loan.
- f_calc_penalty: Calculates late penalty = 5% of overdue balance. Centralised so penalty rule is consistent.

Logic is in the database because the rules must be enforced for every application, user and report,
