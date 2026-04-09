# Spreadsheet Proficiency Solutions

**Context:**
We have two sheets based on the assignment:
1. `ticket` sheet containing tickets with columns: `ticket_id`, `created_at`, `closed_at`, `outlet_id`, `cms_id`.
2. `feedbacks` sheet containing feedbacks with columns: `cms_id`, `feedback_at`, `feedback_rating`, `ticket_created_at`.

---

## 1. Populate `ticket_created_at` in the `feedbacks` table

**Goal:** Retrieve the `created_at` timestamp from the `ticket` sheet for the corresponding `cms_id`.

**Solution:**
In the `ticket` sheet, `cms_id` is the 5th column and `created_at` is the 2nd column. Because the value we want to return is to the *left* of the value we are looking up, a standard `VLOOKUP` will not work (unless the columns are rearranged). 

Instead, we use the `INDEX` and `MATCH` functions.

If we are writing the formula in the `feedbacks` sheet for row 2 (where `A2` is the `cms_id`), the formula for `ticket_created_at` will be:

```excel
=INDEX(ticket!B:B, MATCH(A2, ticket!E:E, 0))
```

* **`MATCH(A2, ticket!E:E, 0)`**: Searches for the exact `cms_id` in Column E of the `ticket` sheet and returns the relative row number.
* **`INDEX(ticket!B:B, [row_number])`**: Takes that row number and returns the value from Column B (`created_at`) of the `ticket` sheet.

*(Optional)* You can wrap it in `IFERROR` to handle rows where no match is found:
```excel
=IFERROR(INDEX(ticket!B:B, MATCH(A2, ticket!E:E, 0)), "Not Found")
```

---

## 2. Fetch outlet-wise count of tickets created AND closed in:

### a) The same day

**Goal:** Count the number of tickets per outlet where the date of `created_at` exactly matches the date of `closed_at`, ignoring the time.

**Solution:**
Since `created_at` and `closed_at` are timestamps, we need to extract just their date portions. In a spreadsheet, dates are stored as decimals, so using `INT()` will extract just the date.

1. **Create a Helper Column in the `ticket` sheet (e.g., Column F - "same_day"):**
   ```excel
   =INT(B2)=INT(C2)
   ```
   This formula returns `TRUE` if the dates match, and `FALSE` otherwise.

2. **Calculate Outlet-wise Count in a Summary Table:**
   Assuming your summary table has the `outlet_id` in cell A2, use `COUNTIFS`:
   ```excel
   =COUNTIFS(ticket!D:D, A2, ticket!F:F, TRUE)
   ```
   *This counts how many times the `outlet_id` matches AND the `same_day` helper column is TRUE.*

---

### b) Same hour of the same day

**Goal:** Count tickets per outlet where both the date AND the specific hour block (0-23) match. 

**Solution:**
We use a similar logic but add an extra condition checking `HOUR()`.

1. **Create a Helper Column in the `ticket` sheet (e.g., Column G - "same_hour"):**
   ```excel
   =AND(INT(B2)=INT(C2), HOUR(B2)=HOUR(C2))
   ```
   This ensures that both the day is identically the same `AND` the exact hour block matches (e.g., `16:45:43` and `16:20:00` are both hour 16, so they match).

2. **Calculate Outlet-wise Count in a Summary Table:**
   Again, assuming your corresponding summary table has `outlet_id` in cell A2, use `COUNTIFS`:
   ```excel
   =COUNTIFS(ticket!D:D, A2, ticket!G:G, TRUE)
   ```
   *This counts how many times the `outlet_id` matches AND the `same_hour` helper column is TRUE.*
