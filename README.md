\# SACCO LOAN Tracker

\*\*Name:\*\* GUMIRA Allen

\*\*Student ID:\*\* 20251SEN101

\*\*Group:\*\* C

\*\*Project:\*\* SACCO LOAN Tracker

\*\*Database:\*\* Oracle 21c XE - PDB: AL\_PDB\_20251SEN101

\*\*User:\*\* AL\_20251SEN101



\## 1. Problem

SACCO members need a secure system to track loans, repayments and transactions. Manual tracking causes errors, fraud and lost records.



\## 2. Data Source

\- Real SACCO loan operations: members, loans, repayments, transactions

\- Tables: members, loans, bank\_transactions, audit\_log



\## 3. Business Process

1\. Member registers -> 2. Applies for loan -> 3. Loan approved -> 4. Disbursement -> 5. Repayment -> 6. Audit log records every action



\## 4. ERD / Design

\- members (member\_id PK) 1 - \* loans

\- loans (loan\_id PK) 1 - \* repayments

\- bank\_transactions (transaction\_id PK) -> audit\_log

\- audit\_log (log\_id PK, user\_name, action\_date, table\_name, operation, result)



\## 5. How to Run

```sql

\-- Connect

CONNECT AL\_20251SEN101/your\_password@localhost:1521/AL\_PDB\_20251SEN101

\-- Run scripts in phase order 1 to 7

@phase7/security.sql

