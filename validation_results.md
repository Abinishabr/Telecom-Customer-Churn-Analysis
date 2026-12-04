# Data Validation Results

This document summarizes the results of the data quality checks performed during the Telecom Customer Churn Analysis project.

Results are based on the validation queries in the SQL data validation script and the analytical view validation in the exploratory data analysis script.

## 1. Record Counts

| Table        | Records |
| ------------ | ------- |
| Demographics | 7,043   |
| Population   | 1,671   |
| Locations    | 7,043   |
| Services     | 7,043   |
| Status       | 7,043   |

## 2. Data Quality Checks

| Validation Check                                               | Result    |
| -------------------------------------------------------------- | --------- |
| Customers missing a location, service or status record         | 0 rows    |
| Missing values in the 12 essential columns checked             | 0 in each |
| Ages below 0 or above 120                                      | 0 rows    |
| Negative tenure, monthly charge or total revenue               | 0 rows    |
| Inconsistent customer status, churn label or churn value       | 0 rows    |
| Missing or unexpected churn reasons and categories              | 0 rows    |
| Missing revenue values or revenue differences exceeding $0.01  | 0 rows    |

## 3. Analytical View Validation

| Metric           | Result |
| ---------------- | ------ |
| Total Records    | 7,043  |
| Unique Customers | 7,043  |

## 4. Conclusion

All documented data validation checks returned satisfactory results.

The five main tables contained the expected record counts. No missing customer relationships, invalid numerical values, inconsistent churn classifications or significant revenue calculation mismatches were identified.

The consolidated analytical view contained 7,043 records representing 7,043 unique customers.

The dataset was therefore considered ready for exploratory data analysis and business analysis.
