# Innovation - SACCO Loan Tracker Dashboard
**Tool:** Python 3.11 + Flask + cx_Oracle
**Student:** GUMIRA Allen | 20251SEN101 | Group C

## What it does
Live dashboard showing total members, total loans, active loans, overdue loans.
It reads live from Oracle PDB. If PDB is not connected, it shows demo data so demo never crashes.

## How to run
1. `pip install -r requirements.txt`
2. Edit `app.py` - put YOUR PDB user / password / service name
3. `python app.py`
4. Open `http://localhost:5000`

## Security
- Uses bind variables only, no string concatenation
- No real password in repo
- All writes go through Oracle triggers - dashboard cannot bypass rules

## Screenshots
See `../screenshots/dashboard.png`
