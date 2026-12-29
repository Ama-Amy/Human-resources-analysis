# HR Workforce Analysis
> *Who leaves, who makes up the workforce and how well recruitment works, so HR can act on figures it can trust.*

---

## Table of Contents
1. [Project Overview](#1-project-overview)
2. [Objectives](#2-objectives)
3. [Project Scope & Tools](#3-project-scope--tools)
4. [Repository Structure](#4-repository-structure)
5. [Data Workflow](#5-data-workflow)
6. [Data Model & Schema](#6-data-model--schema)
7. [ERD - Entity Relationship Diagram](#7-erd---entity-relationship-diagram)
8. [Analysis & Metrics](#8-analysis--metrics)
9. [Key Insights](#9-key-insights)
10. [Recommendations](#10-recommendations)
11. [Assumptions & Limitations](#11-assumptions--limitations)
12. [Future Enhancements](#12-future-enhancements)
13. [Deliverables](#13-deliverables)
14. [Author](#14-author)

---

## 1. Project Overview

**Context:** This began as a group learning project with a Power BI dashboard built on an HR spreadsheet. I rebuilt it from the raw file so the figures can be checked and explained.

**Problem Statement:** Why do people leave, how is the workforce made up, and which recruitment sources bring people who stay?

**Approach:** I cleaned and queried the data in MySQL, analysed it in Python and rebuilt the dashboard in Power BI, matching control totals across the three.

**Outcome:** A one-page dashboard and memo. 104 of 311 people (33.4%) had left, and an error was found in the earlier cleaned file.

![HR dashboard](visuals/p4_dashboard.png)

---

## 2. Objectives

- **Primary Objective:** Quantify who has left, why, and from which departments.
- **Secondary Objective 1:** Compare retention and performance across recruitment sources.
- **Secondary Objective 2:** Determine the gender pay difference in roles with enough people to compare.
- **Secondary Objective 3:** Build a dashboard whose totals match SQL and Python.

> 💡 *Every analysis decision in this project traces back to one of these objectives.*

---

## 3. Project Scope & Tools

### Scope

| Dimension | Details |
|-----------|---------|
| **In Scope** | Turnover, workforce mix, pay, performance, engagement, satisfaction, recruitment and attendance |
| **Out of Scope** | Individual-level reporting (privacy), and prediction of who will leave (not part of the brief) |
| **Time Period** | Hires from January 2006 to July 2018; exits up to November 2018 |
| **Granularity** | One row per employee; results reported as group totals |

### Tools & Technologies

| Category | Tool(s) Used |
|----------|-------------|
| Data Storage | Excel workbook (source), MySQL, CSV |
| Data Processing | SQL (MySQL) |
| Analysis | SQL, Python (pandas) |
| Visualization | Power BI (DAX), Matplotlib |
| Version Control | GitHub |
| Documentation | Markdown |
| Other | MySQL Workbench, VS Code |

---

## 4. Repository Structure

```
project-root/
│
├── data/
│   ├── raw/                  # Notes on the source file (file not published)
│   ├── processed/            # Group-total summaries
│   └── external/             # Note: no external data used
│
├── notebooks/                # Python notebook and HTML export
├── queries/
│   ├── exploratory/          # Quality checks
│   ├── transformations/      # Load, clean, reporting view
│   └── final/                # Questions 1 to 4
│
├── reports/                  # Dashboard PDF
├── visuals/                  # Dashboard image and charts
├── docs/                     # Project brief, data notes, memo
├── project_metadata.yml
└── README.md
```

---

## 5. Data Workflow

```
HR workbook (311 rows, 36 columns)
      ↓
CSV loaded as text into a MySQL staging table
      ↓
Cleaned, typed table and reporting view
      ↓
SQL queries (questions 1-4) and Python (questions 5-7)
      ↓
Power BI dashboard, charts and memo
```

1. **Source:** An Excel workbook, one row per employee. Human Resources Data Set by Dr. Rich Huebner and Dr. Carla Patalano, from [Kaggle](https://www.kaggle.com/datasets/rhuebner/human-resources-data-set). It is synthetic teaching data, shared under the [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/) licence. The data file is not redistributed here.
2. **Ingestion:** The employee sheet was saved as CSV and loaded with `LOAD DATA INFILE`, every column as text.
3. **Cleaning:** Fixed swapped days and months in dates, removed extra spaces and made capital letters consistent.
4. **Transformation:** Built `hr_employees` without names, dates of birth or postcodes, and the view `v_hr_report`.
5. **Analysis:** Group comparisons in SQL, rank correlation and charts in Python.
6. **Output:** Dashboard, one-page memo, notebook and group-total summaries.

**Checks:** 311 employees, 104 leavers and a total salary of 21,465,433 match in SQL, Python and Power BI.

**Error found:** in the earlier cleaned spreadsheet, the leaving-reason column had been sorted on its own. 169 rows differed from the raw data, so the raw values were used.

---

## 6. Data Model & Schema

### Dataset / Table: `hr_employees`

| Field Name | Data Type | Description | Example Value |
|------------|-----------|-------------|---------------|
| `emp_id` | int | Employee number | 1 (illustrative) |
| `department` | string | Department | Production |
| `position` | string | Job title | Production Technician I |
| `sex` | string | As recorded | F |
| `race` | string | As recorded | Asian |
| `hispanic_latino` | string | Yes or No | No |
| `citizenship` | string | Citizenship status | US Citizen |
| `salary` | int | Salary as recorded | 60000 |
| `hire_date` | date | Date hired | 2012-01-09 |
| `termination_date` | date | Date left; empty for current staff | 2015-06-30 |
| `is_leaver` | int | 1 if the person has left | 0 |
| `employment_status` | string | Active or type of exit | Voluntarily Terminated |
| `term_reason` | string | Reason for leaving | Another position |
| `recruitment_source` | string | How the person was recruited | Indeed |
| `from_diversity_fair` | int | 1 if hired through a diversity job fair | 0 |
| `performance_score` | string | Performance rating | Fully Meets |
| `engagement` | decimal | Engagement survey score (out of 5) | 4.20 |
| `satisfaction` | int | Satisfaction score (out of 5) | 4 |
| `absences` | int | Number of absences | 5 |
| `days_late` | int | Days late in the last 30 | 0 |

> **Row count:** 311 rows
> **Date range:** 2006 to 2018
> **Key join / relationship:** none; this is a single-table project

---

## 7. ERD - Entity Relationship Diagram

There is one analysis table, so there are no joins. The diagram shows its main fields.

```mermaid
erDiagram
    HR_EMPLOYEES {
        int emp_id PK
        string department
        string position
        int salary
        date hire_date
        date termination_date
        int is_leaver
        string recruitment_source
        string performance_score
    }
```

---

## 8. Analysis & Metrics

### Analytical Approach

Descriptive and exploratory analysis answering seven questions from the [project brief](docs/p4_HR_Analysis_Project_Brief.xlsx). No predictive modelling.

### Key Metrics Defined

| Metric | Plain-Language Definition | Why It Matters |
|--------|--------------------------|----------------|
| `Termination rate` | Leavers divided by everyone employed in the data, 2006 to 2018 (not an annual rate) | Shows where people are lost |
| `Still employed %` | Share of a group who have not left | Compares recruitment sources |
| `Gender pay gap` | Difference between male and female average salary, as a share of the male average (current staff) | Tests pay fairness in comparable roles |
| `Average absences` | Total absences divided by number of employees | Compares departments of different sizes |

### Methods Used

- Counts, averages and rates by group in SQL
- Gender pay comparison in roles with at least five women and five men
- Spearman rank correlation between performance, engagement and satisfaction
- Charts in Matplotlib and Power BI

---

## 9. Key Insights

**Insight 1: A third of people have left**
104 of 311 (33.4%) left: 88 voluntarily and 16 for cause. Another position (20), unhappy (14) and more money (11) account for 45 exits.

**Insight 2: Production loses the largest share**
83 of 209 Production employees left (39.7%), against 16.1% in Sales. Software Engineering is 36.4%, but has only 11 people.

**Insight 3: Retention differs by recruitment source**
Among sources with at least 10 hires, still employed: Website 92.3% (13 hires), Employee Referral 83.9%, LinkedIn 76.3%, Indeed 75.9%, CareerBuilder 52.2%, Diversity Job Fair 44.8%, Google Search 38.8%.

![Recruitment sources](visuals/p4_q6_recruitment.png)

**Insight 4: Pay is close in the roles that can be compared**
Among the three roles with at least five women and five men, the gap is about 3% in either direction: women average slightly more in both Production Technician roles, and men slightly more as Area Sales Managers. These cover 139 of 207 current staff, so the finding does not describe the whole company. It also does not allow for length of service or performance.

**Insight 5: Performance moves with engagement**
Higher performance goes with higher engagement (rank correlation 0.39) and, more weakly, satisfaction (0.20).

![Engagement and satisfaction by performance](visuals/p4_q5_performance.png)

**Insight 6: Sales has the most absence and lateness**
Sales averages 11.55 absences and 0.65 days late in the last 30, the highest of any department group.

![Absence and lateness](visuals/p4_q7_attendance.png)

**Workforce mix:** 176 women and 135 men across all employees. IT/IS is 44% female and Production 60%.

---

## 10. Recommendations

| Priority | Recommendation | Based On | Suggested Owner |
|----------|---------------|----------|-----------------|
| High | Run stay and exit interviews in Production | Insights 1 and 2 | HR and Production managers |
| Medium | Grow employee referrals, and review support for new hires from other sources. Keep diversity job fairs and find out why fewer of those hires remain | Insight 3 | Recruitment team |
| Low | Hold regular engagement check-ins, starting with the 31 people rated below Fully Meets, and review after six months | Insight 5 | Line managers |

---

## 11. Assumptions & Limitations

### Assumptions
- Dates that could be read two ways were converted to match the source's month/day format.
- A blank termination date means the person is still employed.
- Recorded salaries are comparable within a role.

### Limitations
- This appears to be a practice dataset, not a real company.
- People hired in different years have had different amounts of time to leave.
- The data does not say what period the absence figure covers.
- Some groups are small, and none of these patterns shows cause.

---

## 12. Future Enhancements

- [ ] Calculate turnover for each year, to replace the whole-period rate.
- [ ] Compare retention by source among people hired in the same years.
- [ ] Allow for length of service and performance in the pay comparison.
- [ ] Confirm the dataset's source and licence.
      
---

## 13. Deliverables

| Deliverable | Description | Location |
|-------------|-------------|----------|
| Project brief | Questions, tasks and deliverables | [`docs/p4_HR_Analysis_Project_Brief.xlsx`](docs/p4_HR_Analysis_Project_Brief.xlsx) |
| SQL scripts | Build, checks and questions 1 to 4 | [`queries/`](queries) |
| Notebook | Checks and questions 5 to 7 | [`notebooks/p4_analysis.ipynb`](notebooks/p4_analysis.ipynb) |
| Dashboard | One-page Power BI report | [`reports/p4_report.pdf`](reports/p4_report.pdf) |
| Memo | Findings and recommendations | [`docs/p4_memo.pdf`](docs/p4_memo.pdf) |
| Summaries | Group totals only | [`data/processed/`](data/processed) |

**Privacy:** no employee-level data is published. Only group totals are shared.

---

## 14. Author

**Chiamaka Vanessa Ijezie**
Data Analyst | GRC (Data Protection)

- 🔗 [LinkedIn](https://www.linkedin.com/in/chiamaka-vanessa-ijezie-techieuj/)
- 💼 [Portfolio](https://ama-amy.github.io) | [GitHub](https://github.com/Ama-Amy)
- 📧 vanessaijezie@gmail.com

The rebuild shown here is my own work, with AI assistance for guidance and drafting.

---

*Last updated: December 2026*
