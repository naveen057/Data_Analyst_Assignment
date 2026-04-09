# Data Analyst Assignment

## Folder Structure

```
Data_Analyst_Assignment/
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx         # The workbook containing data and analysis
│
├── Python/
│   ├── 01_Time_Converter.py         # Script for minutes conversion
│   └── 02_Remove_Duplicates.py      # Script for string manipulation
│
└── README.md                        # Brief notes on approach
```

## Phase 1: SQL Proficiency

**Folder:** `SQL/`

Contains Schema Setup and Query files for both Hotel Management and Clinic Management systems.

*   `01_Hotel_Schema_Setup.sql` & `02_Hotel_Queries.sql`: Creates hotel tables and fetches ranking, total billings, most ordered items, and customer analytics using `ROW_NUMBER()`, `RANK()`, and multiple window functions.
*   `03_Clinic_Schema_Setup.sql` & `04_Clinic_Queries.sql`: Sets up Clinic structures and executes complex joins, subqueries, and window functions to retrieve monthly breakdown of profits, and identifies top performing clinics per state/city.

---

## Phase 2: Spreadsheet Proficiency

**Workbook:** `Spreadsheets/Ticket_Analysis.xlsx`

The workbook contains 4 sheets:

| Sheet | Purpose |
|---|---|
| `ticket` | Source data with 15 sample tickets + helper columns (F: same_day_flag, G: same_hour_flag) |
| `feedbacks` | 10 feedback rows with `INDEX-MATCH` formula populating `ticket_created_at` |
| `Same_Day_Analysis` | Outlet-wise count of tickets created & closed on the same day |
| `Same_Hour_Analysis` | Outlet-wise count of tickets created & closed in the same hour of the same day |

### Solutions Summary

**1. Populate `ticket_created_at`** — Uses `INDEX-MATCH` (not VLOOKUP) because the return column (`created_at`, col B) is to the left of the lookup column (`cms_id`, col E):

```
=IFERROR(INDEX(ticket!B:B, MATCH(A2, ticket!E:E, 0)), "Not Found")
```

**2a. Same-day ticket count** — Helper column checks if date portions match, then `COUNTIFS` aggregates per outlet:

```
Helper:  =INT(B2) = INT(C2)
Count:   =COUNTIFS(ticket!D:D, A5, ticket!F:F, TRUE)
```

**2b. Same-hour ticket count** — Adds hour comparison on top of the date check:

```
Helper:  =AND(INT(B2) = INT(C2), HOUR(B2) = HOUR(C2))
Count:   =COUNTIFS(ticket!D:D, A5, ticket!G:G, TRUE)
```

---

## Phase 3: Python Proficiency

### 1. Time Converter (`Python/01_Time_Converter.py`)

Converts minutes to human-readable form using integer division (`//`) and modulo (`%`).

```
130 -> "2 hrs 10 minutes"
110 -> "1 hr 50 minutes"
```

**Run:** `python Python/01_Time_Converter.py`

### 2. Remove Duplicates (`Python/02_Remove_Duplicates.py`)

Removes duplicate characters from a string using a `for` loop and a `set` to track seen characters. Preserves original order.

```
"programming" -> "progamin"
"hello world" -> "helo wrd"
```

**Run:** `python Python/02_Remove_Duplicates.py`
