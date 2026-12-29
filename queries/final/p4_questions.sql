USE hr_analysis;

-- Q1: Headcount, leavers and termination rate
SELECT COUNT(*) AS total_employees, SUM(is_leaver = 0) AS current_employees,
       SUM(is_leaver) AS leavers, ROUND(100 * AVG(is_leaver), 1) AS termination_rate_pct,
       SUM(employment_status = 'Voluntarily Terminated') AS voluntary,
       SUM(employment_status = 'Terminated for Cause') AS for_cause
FROM hr_employees;

-- Q2a: Leaving reasons
SELECT term_reason,
       SUM(employment_status = 'Voluntarily Terminated') AS voluntary,
       SUM(employment_status = 'Terminated for Cause') AS for_cause,
       COUNT(*) AS leavers
FROM hr_employees WHERE is_leaver = 1
GROUP BY term_reason ORDER BY leavers DESC;

-- Q2b: Department and citizenship (small groups: do not publish the output)
SELECT department, citizenship, COUNT(*) AS employees,
       SUM(employment_status = 'Voluntarily Terminated') AS voluntary,
       SUM(employment_status = 'Terminated for Cause') AS for_cause,
       ROUND(100 * AVG(is_leaver), 1) AS termination_rate_pct
FROM hr_employees
GROUP BY department, citizenship ORDER BY department, employees DESC;

-- Q3a: Gender mix
SELECT department, COUNT(*) AS employees, SUM(sex = 'F') AS female, SUM(sex = 'M') AS male,
       ROUND(100 * AVG(sex = 'F'), 1) AS female_pct
FROM hr_employees GROUP BY department ORDER BY employees DESC;

-- Q3b: Race mix (small groups: do not publish the output)
SELECT department, race, COUNT(*) AS employees
FROM hr_employees GROUP BY department, race ORDER BY department, employees DESC;

-- Q4a: Salary by position, current staff (small groups: do not publish the output)
SELECT department, position, COUNT(*) AS employees, MIN(salary) AS min_salary,
       ROUND(AVG(salary)) AS avg_salary, MAX(salary) AS max_salary
FROM hr_employees WHERE is_leaver = 0
GROUP BY department, position ORDER BY department, avg_salary DESC;

-- Q4b: Gender pay comparison, roles with 5+ of each
SELECT position, SUM(sex = 'F') AS female, SUM(sex = 'M') AS male,
       ROUND(AVG(CASE WHEN sex = 'F' THEN salary END)) AS female_avg,
       ROUND(AVG(CASE WHEN sex = 'M' THEN salary END)) AS male_avg,
       ROUND(100 * (AVG(CASE WHEN sex = 'M' THEN salary END)
                  - AVG(CASE WHEN sex = 'F' THEN salary END))
             / AVG(CASE WHEN sex = 'M' THEN salary END), 1) AS gap_pct
FROM hr_employees WHERE is_leaver = 0
GROUP BY position
HAVING SUM(sex = 'F') >= 5 AND SUM(sex = 'M') >= 5;
