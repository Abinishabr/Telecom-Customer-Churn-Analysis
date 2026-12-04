# Telecom Customer Churn Analysis

## Key Results

- **26.54%** overall churn (1,869 of 7,043 customers)
- **58.82%** churn among Month-to-Month Fiber Optic customers
- **53.33%** churn among customers in their first 6 months

## 1. Project Overview

This project analyzes customer data from a telecommunications company to understand customer churn patterns and identify the factors associated with customer attrition.

Using PostgreSQL and SQL, the analysis examines 7,043 customer records across demographic, location, service and customer status data.

The objective is to identify customer segments with higher churn rates, understand the major reasons for customer attrition and provide data-driven recommendations to support customer retention.

## 2. Tools and Technologies

- **PostgreSQL:** Database management, data cleaning and SQL analysis.
- **pgAdmin 4:** Database administration and query execution.
- **Microsoft Excel:** Data visualization and heatmap creation.
- **GitHub:** Project documentation and version control.

## 3. Dataset Overview

**Dataset Source:** [Telecommunications Industry Customer Churn Dataset – Hugging Face](https://huggingface.co/datasets/bless2504/aadityabansalcodes_telecommunications-industry-customer-churn-dataset)

The dataset consists of five main tables.

| Table | Records | Description |
|---|---:|---|
| Demographics | 7,043 | Customer demographic information |
| Population | 1,671 | Population information by ZIP code |
| Locations | 7,043 | Customer location details |
| Services | 7,043 | Customer subscriptions and billing information |
| Status | 7,043 | Customer status and churn information |

The tables are connected using primary key and foreign key relationships.

## 4. Project Structure

```text
Telecom-Customer-Churn-Analysis/
│
├── sql/
│   ├── 01_schema_and_import.sql
│   ├── 02_data_validation.sql
│   ├── 03_exploratory_data_analysis.sql
│   └── 04_business_analysis.sql
│
├── images/
│   ├── 01_database_schema.png
│   ├── 02_churn_distribution.png
│   ├── 03_churn_by_contract.png
│   ├── 04_churn_by_tenure.png
│   ├── 05_churn_reasons.png
│   └── 06_contract_internet_heatmap.png
│
├── README.md
└── validation_results.md
```

## 5. Data Cleaning and Validation

Population values contained comma separators and were initially imported as text into a staging table. These values were cleaned and converted into integers before being inserted into the final population table.

The following data quality checks were performed:

- Verified imported record counts.
- Checked customer relationships across tables.
- Identified missing values in essential columns.
- Checked for invalid numerical values, including ages, tenure, monthly charges and revenue.
- Verified consistency between customer status, churn label and churn value.
- Checked churn categories and reasons.
- Reconciled total revenue with its components.
- Validated the consolidated analytical view.

**Validation results:**

- No missing customer relationships were identified.
- No missing values were found in the essential columns checked.
- No invalid numerical values were identified.
- Customer status and churn classifications were consistent.
- Churn reasons and categories were present for churned customers only.
- Revenue calculations matched within $0.01.
- The analytical view contained 7,043 rows and 7,043 unique customers.

Detailed validation results are documented in `validation_results.md`.

## 6. Overall Customer Churn

The overall churn rate was calculated using the total number of customers, including newly joined customers, as the denominator.

**Churn Rate = (Churned Customers / Total Customers) × 100**

| Customer Status | Customers | Percentage |
|---|---:|---:|
| Stayed | 4,720 | 67.02% |
| Churned | 1,869 | 26.54% |
| Joined | 454 | 6.45% |
| **Total** | **7,043** | **100%** |

Additional KPIs:

- Average monthly charge: **$64.76**
- Average tenure: **32.39 months**

## 7. Business Questions and Key Findings

### 7.1 How does churn differ by contract type?

| Contract Type | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Month-to-Month | 3,610 | 1,655 | 45.84% |
| One Year | 1,550 | 166 | 10.71% |
| Two Year | 1,883 | 48 | 2.55% |

**Finding:** Month-to-Month customers have the highest churn rate at 45.84%, compared with customers on longer-term contracts.

### 7.2 How does churn differ by customer tenure?

| Tenure Group | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| 0–6 Months | 1,470 | 784 | 53.33% |
| 7–12 Months | 716 | 253 | 35.34% |
| 13–24 Months | 1,024 | 294 | 28.71% |
| 25–48 Months | 1,594 | 325 | 20.39% |
| 49+ Months | 2,239 | 213 | 9.51% |

**Finding:** Customers with shorter tenure show higher churn rates. The highest churn occurs among customers with 0–6 months of tenure.

### 7.3 How does churn differ by age group?

| Age Group | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Under 30 | 1,401 | 304 | 21.70% |
| 30–44 | 1,943 | 475 | 24.45% |
| 45–59 | 1,917 | 459 | 23.94% |
| 60–64 | 640 | 155 | 24.22% |
| 65+ | 1,142 | 476 | 41.68% |

**Finding:** Customers aged 65 and above have a higher churn rate than the other age groups.

### 7.4 How does churn differ by internet service type?

| Internet Type | Customers | Churned | Churn Rate | Average Monthly Charge |
|---|---:|---:|---:|---:|
| Fiber Optic | 3,035 | 1,236 | 40.72% | $91.53 |
| Cable | 830 | 213 | 25.66% | $60.28 |
| DSL | 1,652 | 307 | 18.58% | $58.18 |
| None | 1,526 | 113 | 7.40% | $21.08 |

**Finding:** Fiber Optic customers have the highest churn rate and the highest average monthly charge among the internet service groups.

### 7.5 How does churn differ by monthly charge?

| Monthly Charge | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Below $30 | 1,653 | 162 | 9.80% |
| $30–59.99 | 1,254 | 327 | 26.08% |
| $60–89.99 | 2,392 | 807 | 33.74% |
| $90 and Above | 1,744 | 573 | 32.86% |

**Finding:** Churn increases across the lower monthly charge groups and reaches its highest rate in the $60–89.99 group. It remains relatively high in the $90 and above group.

### 7.6 How do online security and premium tech support relate to churn?

This analysis includes internet service customers only (5,517 customers).

| Service | Subscription | Customers | Churned | Churn Rate |
|---|---|---:|---:|---:|
| Online Security | Yes | 2,019 | 295 | 14.61% |
| Online Security | No | 3,498 | 1,461 | 41.77% |
| Premium Tech Support | Yes | 2,044 | 310 | 15.17% |
| Premium Tech Support | No | 3,473 | 1,446 | 41.64% |

**Finding:** Customers without online security or premium tech support have substantially higher churn rates than customers subscribed to these services.

### 7.7 What are the major reasons customers leave?

| Churn Category | Customers | Share of Churn |
|---|---:|---:|
| Competitor | 841 | 45.00% |
| Attitude | 314 | 16.80% |
| Dissatisfaction | 303 | 16.21% |
| Price | 211 | 11.29% |
| Other | 200 | 10.70% |

**Top five specific churn reasons:**

| Reason | Customers | Share of Churn |
|---|---:|---:|
| Competitor had better devices | 313 | 16.75% |
| Competitor made better offer | 311 | 16.64% |
| Attitude of support person | 220 | 11.77% |
| Don't know | 130 | 6.96% |
| Competitor offered more data | 117 | 6.26% |

**Finding:** Competitor-related reasons represent the largest category of customer churn, accounting for 45% of churned customers.

### 7.8 Which contract and internet service combination has the highest churn?

| Contract Type | Internet Type | Customers | Churned | Churn Rate |
|---|---|---:|---:|---:|
| Month-to-Month | Fiber Optic | 1,882 | 1,107 | 58.82% |
| Month-to-Month | Cable | 423 | 187 | 44.21% |
| Month-to-Month | DSL | 787 | 262 | 33.29% |
| Month-to-Month | None | 518 | 99 | 19.11% |
| One Year | Fiber Optic | 587 | 98 | 16.70% |

The table presents the five highest-churn segments.

**Finding:** Month-to-Month Fiber Optic customers have the highest observed churn rate at **58.82%**, with 1,107 churned customers out of 1,882.

### 7.9 What is the financial exposure associated with churned customers?

| Metric | Value |
|---|---:|
| Historical Revenue of Churned Customers | $3,684,459.82 |
| Monthly Charge Exposure | $139,130.85 |
| Annualized Charge Exposure | $1,669,570.20 |

**Note:** Historical revenue represents revenue associated with churned customers, not actual lost revenue. Annualized charge exposure is a hypothetical estimate based on monthly charges, assuming those charges remain unchanged.

## 8. Business Recommendations

Based on the observed patterns, the following actions could be investigated:

1. **Longer-term contracts:** Explore incentives for Month-to-Month customers, particularly Fiber Optic subscribers, to switch to longer-term plans.
2. **Early customer engagement:** Strengthen onboarding and follow-up activities during the first six months of the customer relationship.
3. **Competitive positioning:** Review device offerings, pricing and data plans against competitors.
4. **Customer support improvement:** Investigate support-related dissatisfaction and provide additional staff training where needed.
5. **Service bundles:** Evaluate targeted online security and premium tech support offers for eligible internet customers.
6. **Older customer retention:** Investigate the factors associated with higher churn among customers aged 65 and above.

These recommendations are suggested areas for further investigation and testing, rather than proven solutions.

## 9. Visualizations

### 9.1 Database Schema

![Database Schema](images/01_database_schema.png)

### 9.2 Customer Status Distribution

![Customer Status Distribution](images/02_churn_distribution.png)

### 9.3 Churn by Contract

![Churn by Contract](images/03_churn_by_contract.png)

### 9.4 Churn by Tenure

![Churn by Tenure](images/04_churn_by_tenure.png)

### 9.5 Major Churn Reasons

![Churn Reasons](images/05_churn_reasons.png)

### 9.6 Contract and Internet Service Churn Heatmap

![Contract Internet Heatmap](images/06_contract_internet_heatmap.png)

## 10. SQL Skills Demonstrated

- Database and table creation
- Primary keys, foreign keys and CHECK constraints
- Data import and staging tables
- Data cleaning using REPLACE and CAST
- Data validation and consistency checks
- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and ORDER BY
- CASE statements
- Common Table Expressions (CTEs)
- Subqueries
- UNION ALL and FILTER
- Creating analytical views
- Customer segmentation
- Business KPI calculations
- Churn and financial analysis

## 11. Project Limitations

The analysis identifies associations between customer characteristics and churn. These results do not establish that any individual factor directly causes customer churn.

Factors such as contract type, internet service, monthly charges and customer age may overlap. Further investigation would be required to establish the reasons behind these relationships.

## 12. Conclusion

This project used PostgreSQL and SQL to analyze 7,043 telecom customer records and identify important patterns associated with customer churn.

The analysis highlighted higher churn rates among Month-to-Month customers, customers with shorter tenure, Fiber Optic subscribers and customers without certain additional services.

The most significant segment-level finding was the 58.82% churn rate among Month-to-Month Fiber Optic customers.

These findings provide a foundation for further customer retention analysis and data-driven business decisions.

---

**Project Category:** Data Analytics / SQL Portfolio Project  
**Database:** PostgreSQL  
**Visualization:** Microsoft Excel  
**Documentation:** GitHub