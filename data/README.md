# Dataset

## Source

IBM HR Analytics Employee Attrition & Performance Dataset

Kaggle:
https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset

## Dataset Description

The dataset contains 1,470 employee records and 35 original columns.

It includes information related to:

- Employee demographics.
- Job characteristics.
- Compensation.
- Job satisfaction.
- Work environment.
- Employee tenure.
- Attrition status.

## Data Preparation

1. Download the dataset from Kaggle.
2. Extract the CSV file.
3. Import the dataset into PostgreSQL.
4. Name the original table `wa_fn_usec`.
5. Execute the SQL scripts in the `sql/` folder.
6. Export the resulting analytical view `vw_hr_analytics` as a CSV file.

The exported file must be saved as:

`data/hr_analytics.csv`

## Data Availability

The dataset is not included in this repository.

Users must download it from the original source and follow the instructions above.

## Data Quality

The original dataset was checked for:

- Missing values.
- Duplicate records.
- Duplicate employee identifiers.
- Constant columns.
- Invalid or inconsistent tenure values.
- Logical inconsistencies between age and work experience.

The analysis identified no missing values, duplicate records, duplicate employee identifiers, or inconsistencies in the tested tenure relationships.
