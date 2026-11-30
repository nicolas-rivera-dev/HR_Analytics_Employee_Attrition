# Project Methodology

## 1. Analytical Approach

The project follows a structured data analytics workflow:

1. Business understanding.
2. Data exploration.
3. Data quality assessment.
4. Data preparation.
5. Exploratory data analysis.
6. Statistical analysis.
7. Data visualization and reporting.

## 2. Data Quality Decisions

The original dataset was assessed for missing values, duplicate records, unique identifiers, constant variables, and logical consistency.

Three constant variables were excluded from the analytical view:

- `EmployeeCount`
- `StandardHours`
- `Over18`

`EmployeeNumber` was retained as a unique identifier and used to count distinct employees. It was not treated as an explanatory variable.

Records with zero years of experience or tenure were retained because these are valid values.

## 3. Metric Definitions

**Total Employees**

Distinct count of employee identifiers.

**Attrition Count**

Number of employees whose `Attrition` value is `Yes`.

**Attrition Proportion**

\[
\text{Attrition Proportion} =
\frac{\text{Attrition Count}}{\text{Total Employees}}
\]

This metric represents the proportion of records labeled as attrition within the analyzed dataset. It is not an annual turnover rate.

## 4. Statistical Method

A Chi-square test of independence was used to evaluate the association between overtime status and attrition.

The test was selected because both variables are categorical.

Cramér's V was calculated to complement the significance test with an effect-size measure.

The results indicate an association, but they do not establish causation.

## 5. Analytical Segmentation

Employees were grouped into analytical categories to facilitate comparisons:

- Age groups.
- Monthly income groups.
- Company tenure groups.

The tenure categories used in the analysis were:

- 0–2 years.
- 3–5 years.
- 6 or more years.

## 6. Interpretation Principles

The analysis prioritizes proportions rather than raw counts when comparing groups of different sizes.

Small subgroups are interpreted cautiously because their proportions may be less stable.

All findings are descriptive or associational and must be interpreted within the limitations of the synthetic, cross-sectional dataset.

## 7. Reproducibility

The project uses PostgreSQL for data preparation, Python for exploratory and statistical analysis, and Power BI for interactive reporting.

The source dataset can be obtained from the Kaggle link documented in the repository's `data/README.md`.
