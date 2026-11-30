-- =========================================================
-- HR ANALYTICS & EMPLOYEE ATTRITION
-- 01 - DATA EXPLORATION AND QUALITY CHECKS
-- Database: PostgreSQL
-- Source table: wa_fn_usec
-- =========================================================


-- 1. Total number of records
SELECT
    COUNT(*) AS total_records
FROM wa_fn_usec;


-- 2. Review table structure
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'wa_fn_usec'
ORDER BY ordinal_position;


-- 3. Check duplicate employee identifiers
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT "EmployeeNumber") AS unique_employee_ids
FROM wa_fn_usec;


-- 4. Check duplicate records
SELECT
    COUNT(*) AS duplicate_records
FROM (
    SELECT
        "EmployeeNumber"
    FROM wa_fn_usec
    GROUP BY "EmployeeNumber"
    HAVING COUNT(*) > 1
) AS duplicates;


-- 5. Check missing values
-- Review each column individually.

SELECT
    COUNT(*) FILTER (WHERE "Age" IS NULL) AS missing_age,
    COUNT(*) FILTER (WHERE "Attrition" IS NULL) AS missing_attrition,
    COUNT(*) FILTER (WHERE "Department" IS NULL) AS missing_department,
    COUNT(*) FILTER (WHERE "JobRole" IS NULL) AS missing_job_role,
    COUNT(*) FILTER (WHERE "MonthlyIncome" IS NULL) AS missing_monthly_income,
    COUNT(*) FILTER (WHERE "YearsAtCompany" IS NULL) AS missing_years_at_company,
    COUNT(*) FILTER (WHERE "OverTime" IS NULL) AS missing_overtime
FROM wa_fn_usec;


-- 6. Check constant columns
SELECT
    COUNT(DISTINCT "EmployeeCount") AS employee_count_values,
    COUNT(DISTINCT "StandardHours") AS standard_hours_values,
    COUNT(DISTINCT "Over18") AS over18_values
FROM wa_fn_usec;


-- 7. Review attrition distribution
SELECT
    "Attrition",
    COUNT(*) AS employees,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM wa_fn_usec
GROUP BY "Attrition"
ORDER BY "Attrition";


-- 8. Review department distribution
SELECT
    "Department",
    COUNT(*) AS employees
FROM wa_fn_usec
GROUP BY "Department"
ORDER BY employees DESC;


-- 9. Review numerical ranges
SELECT
    MIN("Age") AS min_age,
    MAX("Age") AS max_age,
    MIN("MonthlyIncome") AS min_monthly_income,
    MAX("MonthlyIncome") AS max_monthly_income,
    MIN("YearsAtCompany") AS min_years_at_company,
    MAX("YearsAtCompany") AS max_years_at_company,
    MIN("TotalWorkingYears") AS min_total_working_years,
    MAX("TotalWorkingYears") AS max_total_working_years
FROM wa_fn_usec;


-- 10. Check logical consistency:
-- Years at company should not exceed total working years.

SELECT
    COUNT(*) AS inconsistent_records
FROM wa_fn_usec
WHERE "YearsAtCompany" > "TotalWorkingYears";


-- 11. Years in current role should not exceed years at company.

SELECT
    COUNT(*) AS inconsistent_records
FROM wa_fn_usec
WHERE "YearsInCurrentRole" > "YearsAtCompany";


-- 12. Total working years should not exceed age.

SELECT
    COUNT(*) AS inconsistent_records
FROM wa_fn_usec
WHERE "TotalWorkingYears" > "Age";