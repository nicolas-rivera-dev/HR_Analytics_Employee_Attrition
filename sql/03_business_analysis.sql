-- =========================================================
-- HR ANALYTICS & EMPLOYEE ATTRITION
-- 03 - BUSINESS ANALYSIS
-- Analytical view: vw_hr_analytics
-- =========================================================


-- 1. Overall employee attrition

SELECT
    COUNT(*) AS total_employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'No'
    ) AS employees_retained,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics;


-- 2. Attrition by department

SELECT
    "Department",

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
GROUP BY "Department"
ORDER BY attrition_rate DESC;


-- 3. Attrition by overtime

SELECT
    "OverTime",

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
GROUP BY "OverTime"
ORDER BY "OverTime";


-- 4. Attrition by tenure group

SELECT
    CASE
        WHEN "YearsAtCompany" BETWEEN 0 AND 2 THEN '0-2 years'
        WHEN "YearsAtCompany" BETWEEN 3 AND 5 THEN '3-5 years'
        ELSE '6+ years'
    END AS tenure_group,

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
GROUP BY
    CASE
        WHEN "YearsAtCompany" BETWEEN 0 AND 2 THEN '0-2 years'
        WHEN "YearsAtCompany" BETWEEN 3 AND 5 THEN '3-5 years'
        ELSE '6+ years'
    END
ORDER BY
    CASE
        WHEN
            CASE
                WHEN "YearsAtCompany" BETWEEN 0 AND 2 THEN '0-2 years'
                WHEN "YearsAtCompany" BETWEEN 3 AND 5 THEN '3-5 years'
                ELSE '6+ years'
            END = '0-2 years' THEN 1
        WHEN
            CASE
                WHEN "YearsAtCompany" BETWEEN 0 AND 2 THEN '0-2 years'
                WHEN "YearsAtCompany" BETWEEN 3 AND 5 THEN '3-5 years'
                ELSE '6+ years'
            END = '3-5 years' THEN 2
        ELSE 3
    END;


-- 5. Attrition by job satisfaction

SELECT
    "JobSatisfaction",

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
GROUP BY "JobSatisfaction"
ORDER BY "JobSatisfaction";


-- 6. Attrition by department and overtime

SELECT
    "Department",
    "OverTime",

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
GROUP BY
    "Department",
    "OverTime"
ORDER BY
    "Department",
    "OverTime";


-- 7. Compare overtime attrition rates by department

WITH overtime_analysis AS (
    SELECT
        "Department",

        "OverTime",

        COUNT(*) AS employees,

        COUNT(*) FILTER (
            WHERE "Attrition" = 'Yes'
        ) AS attrition_count

    FROM vw_hr_analytics
    GROUP BY
        "Department",
        "OverTime"
),

department_rates AS (
    SELECT
        "Department",

        MAX(
            CASE
                WHEN "OverTime" = 'Yes'
                THEN ROUND(attrition_count * 100.0 / employees, 2)
            END
        ) AS overtime_yes_rate,

        MAX(
            CASE
                WHEN "OverTime" = 'No'
                THEN ROUND(attrition_count * 100.0 / employees, 2)
            END
        ) AS overtime_no_rate

    FROM overtime_analysis
    GROUP BY "Department"
)

SELECT
    "Department",
    overtime_no_rate,
    overtime_yes_rate,

    ROUND(
        overtime_yes_rate - overtime_no_rate,
        2
    ) AS percentage_point_difference

FROM department_rates
ORDER BY percentage_point_difference DESC;


-- 8. Attrition by job role and overtime within Sales

SELECT
    "JobRole",
    "OverTime",

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
WHERE "Department" = 'Sales'
GROUP BY
    "JobRole",
    "OverTime"
ORDER BY
    "JobRole",
    "OverTime";


-- 9. Average employee characteristics by attrition status

SELECT
    "Attrition",

    COUNT(*) AS employees,

    ROUND(AVG("Age"), 2) AS avg_age,

    ROUND(AVG("MonthlyIncome"), 2) AS avg_monthly_income,

    ROUND(AVG("TotalWorkingYears"), 2) AS avg_total_working_years,

    ROUND(AVG("YearsAtCompany"), 2) AS avg_years_at_company,

    ROUND(AVG("YearsInCurrentRole"), 2) AS avg_years_in_current_role

FROM vw_hr_analytics
GROUP BY "Attrition"
ORDER BY "Attrition";


-- 10. Attrition by age group

SELECT
    CASE
        WHEN "Age" BETWEEN 18 AND 25 THEN '18-25'
        WHEN "Age" BETWEEN 26 AND 35 THEN '26-35'
        WHEN "Age" BETWEEN 36 AND 45 THEN '36-45'
        WHEN "Age" BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
GROUP BY
    CASE
        WHEN "Age" BETWEEN 18 AND 25 THEN '18-25'
        WHEN "Age" BETWEEN 26 AND 35 THEN '26-35'
        WHEN "Age" BETWEEN 36 AND 45 THEN '36-45'
        WHEN "Age" BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END
ORDER BY age_group;


-- 11. Attrition by monthly income group

SELECT
    CASE
        WHEN "MonthlyIncome" < 3000 THEN 'Below 3,000'
        WHEN "MonthlyIncome" < 6000 THEN '3,000-5,999'
        WHEN "MonthlyIncome" < 9000 THEN '6,000-8,999'
        ELSE '9,000+'
    END AS income_group,

    COUNT(*) AS employees,

    COUNT(*) FILTER (
        WHERE "Attrition" = 'Yes'
    ) AS attrition_count,

    ROUND(
        COUNT(*) FILTER (WHERE "Attrition" = 'Yes') * 100.0
        / COUNT(*),
        2
    ) AS attrition_rate

FROM vw_hr_analytics
GROUP BY
    CASE
        WHEN "MonthlyIncome" < 3000 THEN 'Below 3,000'
        WHEN "MonthlyIncome" < 6000 THEN '3,000-5,999'
        WHEN "MonthlyIncome" < 9000 THEN '6,000-8,999'
        ELSE '9,000+'
    END
ORDER BY income_group;