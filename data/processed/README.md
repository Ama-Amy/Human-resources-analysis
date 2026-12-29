# Processed data

## Employee level (not published)
- **Table `hr_employees` and view `v_hr_report` (MySQL):** 311 cleaned rows, without names, dates of birth or postcodes.
- **Export `p4_hr_employees.csv`:** the view, used by the Python notebook and Power BI.

These still hold one row per person, so they stay private. The SQL in `queries/transformations` recreates them.

**Control totals:** 311 employees, 104 leavers, total salary 21,465,433.

## Group summaries (published)
| File | Contents |
|---|---|
| `p4_summary_headcount.csv` | Headcount, leavers, exit type, termination rate, total salary |
| `p4_summary_leaving_reasons.csv` | Leaving reasons; those under 5 people are grouped |
| `p4_summary_departments.csv` | Leavers, gender mix and attendance by department |
| `p4_summary_race.csv` | Race across all employees; small groups combined |
| `p4_summary_recruitment.csv` | Sources with at least 10 hires |
| `p4_summary_gender_pay.csv` | Current staff, roles with at least 5 women and 5 men |

A positive `gap_pct` means men earn more on average. Admin Offices and Executive Office are combined.
