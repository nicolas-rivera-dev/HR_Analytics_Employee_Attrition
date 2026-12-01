# HR Analytics & Employee Attrition Analysis

## Project Overview

This project analyzes employee attrition patterns in a fictional technology company, NexaTech Solutions, using the IBM HR Analytics Employee Attrition & Performance dataset.

The objective is to identify workforce segments with higher attrition rates, explore how factors such as overtime, tenure, department, job role, and job satisfaction relate to employee attrition, and translate the findings into actionable business recommendations.

The project follows an end-to-end data analytics workflow, combining SQL, Python, statistical analysis, and Power BI.

<img width="975" height="549" alt="image" src="https://github.com/user-attachments/assets/1ebb1390-7275-4765-9989-0b15466b3c13" />
<img width="981" height="534" alt="image" src="https://github.com/user-attachments/assets/f3e187b6-babe-4b79-b480-eca10cea5ece" />

## Business Problem

Employee attrition can affect organizational performance, workforce stability, recruitment costs, and operational continuity.

The company wants to better understand:

- Which departments have higher employee attrition rates?
- Is overtime associated with higher attrition?
- Are employees with shorter tenure more likely to leave?
- How does job satisfaction relate to attrition?
- Which job roles or employee segments deserve further attention?

## Tools & Technologies

- **PostgreSQL:** Data exploration, validation, transformation, and business analysis.
- **Python:** Exploratory data analysis and statistical testing.
- **Pandas & NumPy:** Data manipulation and analysis.
- **Matplotlib & Seaborn:** Data visualization.
- **SciPy:** Chi-square statistical test.
- **Power BI:** Interactive dashboard and business reporting.
- **DAX:** KPI calculations and analytical measures.

## Dataset

Source: [IBM HR Analytics Employee Attrition & Performance – Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)

The dataset contains:

- 1,470 employee records.
- 35 original columns.
- Employee demographic, job, compensation, satisfaction, and tenure information.
- A binary `Attrition` variable indicating whether an employee left the company.

The dataset is synthetic and represents a cross-sectional snapshot. It does not contain actual departure dates or a time period for calculating annual turnover.

## Key Findings

### Overall Attrition

- Total employees: 1,470.
- Employees who left: 237.
- Employees who stayed: 1,233.
- Overall attrition proportion: **16.12%**.

### Department Analysis

| Department | Employees | Attrition | Attrition Rate |
|---|---:|---:|---:|
| Human Resources | 63 | 12 | 19.05% |
| Research & Development | 961 | 133 | 13.84% |
| Sales | 446 | 92 | 20.63% |

Sales has the highest attrition rate among the three departments.

### Overtime Analysis

| Overtime | Employees | Attrition | Attrition Rate |
|---|---:|---:|---:|
| No | 1,054 | 110 | 10.44% |
| Yes | 416 | 127 | 30.53% |

Employees who work overtime have a substantially higher attrition proportion than employees who do not.

The chi-square test also indicates a statistically significant association between overtime and attrition (χ² = 87.56, p < 0.001). Cramér's V is 0.244.

This is an association, not evidence that overtime causes employees to leave.

### Tenure Analysis

| Years at Company | Employees | Attrition | Attrition Rate |
|---|---:|---:|---:|
| 0–2 years | 342 | 102 | 29.82% |
| 3–5 years | 434 | 60 | 13.82% |
| 6+ years | 694 | 75 | 10.81% |

Employees with shorter tenure show a higher attrition proportion, suggesting that early employee retention deserves further attention.

### Job Satisfaction

| Satisfaction Rating | Employees | Attrition | Attrition Rate |
|---|---:|---:|---:|
| 1 | 289 | 66 | 22.84% |
| 2 | 280 | 46 | 16.43% |
| 3 | 442 | 73 | 16.52% |
| 4 | 459 | 52 | 11.33% |

The lowest satisfaction rating has the highest attrition proportion, while the highest satisfaction rating has the lowest.

## Business Recommendations

1. **Review overtime practices:** Investigate workload distribution, overtime frequency, and staffing needs, particularly in teams with high overtime exposure.
2. **Strengthen early employee retention:** Evaluate onboarding, training, mentoring, and employee support during the first two years.
3. **Prioritize the Sales department:** Examine workload, compensation structure, management practices, and role-specific working conditions.
4. **Monitor employee satisfaction:** Use regular feedback mechanisms to identify potential issues before they contribute to employee departures.
5. **Conduct further analysis:** Combine these findings with additional HR data to investigate possible explanations and validate patterns over time.

## How to Reproduce the Analysis
1. Download the dataset from Kaggle.
2. Import the CSV file into PostgreSQL using the table name wa_fn_usec.
3. Execute the SQL scripts in numerical order.
4. Export the analytical view vw_hr_analytics to data/hr_analytics.csv.
5. Install the Python dependencies listed in requirements.txt.
6. Run the Jupyter notebooks in numerical order.
7. Open the Power BI project files and review the dashboard.
More detailed instructions are available in the data/, powerbi/, and docs/ folders.
Limitations
- The dataset is synthetic and does not represent actual company records.
- The analysis is cross-sectional, not longitudinal.
- Attrition rates represent the proportion of employees marked as having left within the dataset, not annual turnover.
- The analysis identifies associations and patterns, not causal relationships.
- Some employee segments have relatively small sample sizes and should be interpreted cautiously.

## Author
Nicolas Rivera - Data Analyst

## Skills demonstrated: 
SQL, PostgreSQL, Python, Pandas, Statistical Analysis, Power BI, DAX, and Data Visualization.
