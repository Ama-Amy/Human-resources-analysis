-- Control totals and date checks
USE hr_analysis;

SELECT COUNT(*) AS total_rows, COUNT(DISTINCT EmpID) AS unique_employees,
       SUM(Termd = '1') AS leavers, SUM(CAST(Salary AS UNSIGNED)) AS total_salary
FROM stg_hr;

SELECT COUNT(*) AS total_rows, MIN(hire_date) AS first_hire, MAX(hire_date) AS last_hire,
       COUNT(termination_date) AS leavers_with_date,
       SUM(termination_date < hire_date) AS left_before_hired,
       SUM(salary) AS total_salary
FROM hr_employees;
