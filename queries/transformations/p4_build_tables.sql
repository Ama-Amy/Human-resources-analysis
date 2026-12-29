-- Build the database, load the raw file and create the clean table and view
CREATE DATABASE IF NOT EXISTS hr_analysis;
USE hr_analysis;

CREATE TABLE stg_hr (
  Employee_Name TEXT, EmpID TEXT, MarriedID TEXT, MaritalStatusID TEXT,
  GenderID TEXT, EmpStatusID TEXT, DeptID TEXT, PerfScoreID TEXT,
  FromDiversityJobFairID TEXT, Salary TEXT, Termd TEXT, PositionID TEXT,
  Position TEXT, State TEXT, Zip TEXT, DOB TEXT, Sex TEXT,
  MaritalDesc TEXT, CitizenDesc TEXT, HispanicLatino TEXT, RaceDesc TEXT,
  DateofHire TEXT, DateofTermination TEXT, TermReason TEXT,
  EmploymentStatus TEXT, Department TEXT, ManagerName TEXT,
  ManagerID TEXT, RecruitmentSource TEXT, PerformanceScore TEXT,
  EngagementSurvey TEXT, EmpSatisfaction TEXT, SpecialProjectsCount TEXT,
  LastPerformanceReview_Date TEXT, DaysLateLast30 TEXT, Absences TEXT
);

-- Put hr_raw.csv in the folder shown by: SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/hr_raw.csv'
INTO TABLE stg_hr CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

CREATE TABLE hr_employees AS
SELECT
  CAST(EmpID AS UNSIGNED) AS emp_id,
  TRIM(Department) AS department,
  TRIM(Position) AS position,
  TRIM(Sex) AS sex,
  TRIM(RaceDesc) AS race,
  CASE LOWER(TRIM(HispanicLatino)) WHEN 'yes' THEN 'Yes' ELSE 'No' END AS hispanic_latino,
  TRIM(CitizenDesc) AS citizenship,
  CAST(Salary AS UNSIGNED) AS salary,
  CASE WHEN DateofHire = '' THEN NULL
       WHEN CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(DateofHire,'/',2),'/',-1) AS UNSIGNED) > 12
         THEN STR_TO_DATE(DateofHire,'%m/%d/%Y')
       ELSE STR_TO_DATE(DateofHire,'%d/%m/%Y') END AS hire_date,
  CASE WHEN DateofTermination = '' THEN NULL
       WHEN CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(DateofTermination,'/',2),'/',-1) AS UNSIGNED) > 12
         THEN STR_TO_DATE(DateofTermination,'%m/%d/%Y')
       ELSE STR_TO_DATE(DateofTermination,'%d/%m/%Y') END AS termination_date,
  CAST(Termd AS UNSIGNED) AS is_leaver,
  TRIM(EmploymentStatus) AS employment_status,
  TRIM(TermReason) AS term_reason,
  TRIM(RecruitmentSource) AS recruitment_source,
  CAST(FromDiversityJobFairID AS UNSIGNED) AS from_diversity_fair,
  TRIM(PerformanceScore) AS performance_score,
  CAST(EngagementSurvey AS DECIMAL(3,2)) AS engagement,
  CAST(EmpSatisfaction AS UNSIGNED) AS satisfaction,
  CAST(Absences AS UNSIGNED) AS absences,
  CAST(DaysLateLast30 AS UNSIGNED) AS days_late
FROM stg_hr;

CREATE VIEW v_hr_report AS SELECT * FROM hr_employees;
