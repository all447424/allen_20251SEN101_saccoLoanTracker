# SACCO Loan Tracker

**Student:** Allen - 20251SEN101  
**Database:** Oracle (PDB)  
**Project:** Track members, loans and repayments for a SACCO

## What This Project Does
- Stores members by district
- Stores different loan types (School Fees, Business, Agriculture)
- Records loans taken by members
- Records repayments for each loan
- Calculates total repaid and remaining balance per loan

## Database Design
- **ERD:** `doc/design/erd.drawio.png` and `erd.drawio`
- **Data Dictionary:** `doc/design/data_dictionary_updated.md`
- **Normalization:** `doc/design/normalization.md`

## How To Run (Oracle)

Run the files in this order:

1. `db/01_create_pdb.sql` - Create PDB
2. `db/02_tablespaces.sql` - Create tablespaces
3. `db/03_users_roles.sql` - Create users and roles
4. `db/schema.sql` - Create 5 tables (DISTRICT, MEMBER, LOAN_TYPE, LOAN, REPAYMENT)
5. `db/05_seed_data.sql` - Insert sample data
6. `db/06_queries.sql` - Run test queries

## Tables
| Table | Description |
| --- | --- |
| DISTRICT | Where members live |
| MEMBER | SACCO members |
| LOAN_TYPE | Type of loan |
| LOAN | Loans taken by members |
| REPAYMENT | Payments made for a loan |

## Example Queries
- All members with district
- All loans with member and loan type
- Total repaid and balance remaining per loan
- Pending loans only
- Total loans per district

See `db/06_queries.sql` for all queries.
