-- =========================================================
-- HR ANALYTICS & EMPLOYEE ATTRITION
-- 02 - DATA PREPARATION
-- Database: PostgreSQL
-- Source table: wa_fn_usec
-- Analytical view: vw_hr_analytics
-- =========================================================


-- 1. Create analytical view
-- Excluded columns:
-- EmployeeCount
-- StandardHours
-- Over18
--
-- These columns have constant values and do not contribute
-- useful information to the analysis.

CREATE OR REPLACE VIEW vw_hr_analytics AS

SELECT
    "Age",
    "Attrition",
    "BusinessTravel",
    "DailyRate",
    "Department",
    "DistanceFromHome",
    "Education",
    "EducationField",
    "EmployeeNumber",
    "EnvironmentSatisfaction",
    "Gender",
    "HourlyRate",
    "JobInvolvement",
    "JobLevel",
    "JobRole",
    "JobSatisfaction",
    "MaritalStatus",
    "MonthlyIncome",
    "MonthlyRate",
    "NumCompaniesWorked",
    "OverTime",
    "PercentSalaryHike",
    "PerformanceRating",
    "RelationshipSatisfaction",
    "StockOptionLevel",
    "TotalWorkingYears",
    "TrainingTimesLastYear",
    "WorkLifeBalance",
    "YearsAtCompany",
    "YearsInCurrentRole",
    "YearsSinceLastPromotion",
    "YearsWithCurrManager"

FROM wa_fn_usec;


-- 2. Validate number of records

SELECT
    COUNT(*) AS total_records
FROM vw_hr_analytics;


-- 3. Validate number of columns

SELECT
    COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_name = 'vw_hr_analytics';


-- 4. Review analytical view

SELECT *
FROM vw_hr_analytics
LIMIT 10;


-- 5. Export instructions:
-- Export the view as CSV using PostgreSQL client tools
-- or DBeaver.
--
-- Expected file:
-- data/hr_analytics.csv