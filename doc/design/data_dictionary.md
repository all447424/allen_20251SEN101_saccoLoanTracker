# Data Dictionary - Loan 101 Project

## 1. DISTRICT
district_id - TEXT, PK, Example: D01 - Unique code for district
district_name - TEXT, Example: Kigali - Name of district

## 2. MEMBER
member_id - TEXT, PK, Example: M001 - Unique code for member
member_name - TEXT, Example: Member 001 - Full name of member
district_id - TEXT, FK -> DISTRICT.district_id, Example: D01 - Where member lives

## 3. LOAN_TYPE
loan_type_id - TEXT, PK, Example: LT01 - Unique code for loan type
loan_type_name - TEXT, Example: School fees - Purpose of loan

## 4. LOAN
loan_id - NUMBER, PK, Example: 101 - Unique loan number
member_id - TEXT, FK -> MEMBER.member_id, Example: M001 - Who took loan
application_date - DATE (DD_MM_YYYY), Example: 10_01_2026 - Date loan applied
loan_type_id - TEXT, FK -> LOAN_TYPE.loan_type_id, Example: LT01 - Type of loan
loan_amount - NUMBER, Example: 500000 - Amount borrowed
interest_rate - NUMBER, Example: 0.12 - 12% interest
status - TEXT, Example: Approved - Approved / Pending / Rejected

## 5. REPAYMENT
repayment_id - NUMBER, PK, Example: 1 - Unique repayment number
loan_id - NUMBER, FK -> LOAN.loan_id, Example: 101 - Which loan was repaid
repayment_date - DATE (DD_MM_YYYY), Example: 15_01_2026 - Date paid
repayment_amount - NUMBER, Example: 50000 - Amount paid

## Calculated fields - NOT stored
total_due = loan_amount * (1 + interest_rate) = 500000 * 1.12 = 560000
total_paid = SUM(repayment_amount) = 50000 + 50000 = 100000
repayment_count = COUNT(repayment) = 2
loan_status = If total_paid >= total_due then PAID else PARTIAL = PARTIAL

## Keys Summary
PK = Primary Key, unique for each row
FK = Foreign Key, links to another table
