# Test Results - SACCO Loan Tracker
- Student: Allen - 20251SEN101 - Group C
- PDB: AL_PDB_20251SEN101

## Procedures
- p_register_member: PASSED - Member created
- p_disburse_loan: PASSED - Loan 100,000 disbursed
- p_record_repayment: PASSED - Balance 100,000 -> 80,000
- p_apply_penalty: PASSED - Penalty 4000 applied
- p_apply_penalties_bulk: PASSED - 0 overdue loans, no error

## Functions
- f_calc_interest(100000,12,12) = 12000 PASSED
- f_get_loan_balance(1) = 80000 PASSED
- f_check_eligibility(1) = YES PASSED
- f_calc_penalty(80000) = 4000 PASSED

## Package
- pkg_sacco_loan: PASSED - f_calc_interest=12000, f_get_loan_balance=80000

## Window Functions
- RANK() PASSED
- SUM() OVER() PASSED - Running total 20000
- LAG() PASSED - Prev blank for first row
- ROW_NUMBER() PASSED - Latest loan per member

## Final Check
- 11 objects VALID
- 5 tables present
- Members=1, Loans=1
