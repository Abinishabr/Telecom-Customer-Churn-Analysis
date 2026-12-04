---- Project: Telecom Customer Churn Analysis
---- Purpose: Data cleaning and validation

---- 1. Verify imported record counts
SELECT 'Demographics' AS table_name, COUNT(*) AS total_records
FROM demographics
UNION ALL
SELECT 'Population', COUNT(*)
FROM population
UNION ALL
SELECT 'Locations', COUNT(*)
FROM locations
UNION ALL
SELECT 'Services', COUNT(*)
FROM services
UNION ALL
SELECT 'Status', COUNT(*)
FROM status;

---- 2. Check for missing customer records

SELECT d.customer_id
FROM demographics d
LEFT JOIN locations l
    ON d.customer_id = l.customer_id
LEFT JOIN services s
    ON d.customer_id = s.customer_id
LEFT JOIN status st
    ON d.customer_id = st.customer_id
WHERE l.customer_id IS NULL
   OR s.customer_id IS NULL
   OR st.customer_id IS NULL;

-- 3. Check missing values in essential columns

SELECT
    COUNT(*) FILTER (WHERE d.age IS NULL) AS missing_age,
    COUNT(*) FILTER (WHERE s.tenure_in_months IS NULL) AS missing_tenure,
    COUNT(*) FILTER (WHERE s.contract IS NULL OR TRIM(s.contract) = '') AS missing_contract,
    COUNT(*) FILTER (WHERE s.internet_type IS NULL OR TRIM(s.internet_type) = '') AS missing_internet_type,
    COUNT(*) FILTER (WHERE s.monthly_charge IS NULL) AS missing_monthly_charge,
    COUNT(*) FILTER (WHERE s.total_revenue IS NULL) AS missing_revenue,
    COUNT(*) FILTER (WHERE s.internet_service IS NULL) AS missing_internet_service,
    COUNT(*) FILTER (WHERE s.online_security IS NULL) AS missing_security,
    COUNT(*) FILTER (WHERE s.premium_tech_support IS NULL) AS missing_tech_support,
    COUNT(*) FILTER (WHERE st.customer_status IS NULL OR TRIM(st.customer_status) = '') AS missing_status,
    COUNT(*) FILTER (WHERE st.churn_label IS NULL) AS missing_churn_label,
    COUNT(*) FILTER (WHERE st.churn_value IS NULL) AS missing_churn_value
FROM demographics d
JOIN services s
    ON d.customer_id = s.customer_id
JOIN status st
    ON d.customer_id = st.customer_id;


-- 4. Check invalid numerical values

SELECT customer_id, age
FROM demographics
WHERE age < 0 OR age > 120;

SELECT customer_id, tenure_in_months,
       monthly_charge, total_revenue
FROM services
WHERE tenure_in_months < 0
   OR monthly_charge < 0
   OR total_revenue < 0;

-- 5. Validate churn classification

SELECT customer_id, customer_status,
       churn_label, churn_value
FROM status
WHERE churn_label IS DISTINCT FROM (churn_value = 1)
   OR customer_status IS NULL
   OR customer_status NOT IN ('Churned', 'Stayed', 'Joined')
   OR (customer_status = 'Churned' AND churn_value IS DISTINCT FROM 1)
   OR (customer_status IN ('Stayed', 'Joined') AND churn_value IS DISTINCT FROM 0);
-- 6. Check churn reasons and categories
-- Reasons are expected only for churned customers.

SELECT customer_id, churn_value,
       churn_category, churn_reason
FROM status
WHERE
    (churn_value = 1 AND (
        NULLIF(TRIM(churn_category), '') IS NULL
        OR NULLIF(TRIM(churn_reason), '') IS NULL
    ))
    OR
    (churn_value = 0 AND (
        NULLIF(TRIM(churn_category), '') IS NOT NULL
        OR NULLIF(TRIM(churn_reason), '') IS NOT NULL
    ));

-- 7. Validate total revenue calculation

SELECT customer_id, total_revenue,
       total_charges - total_refunds
       + total_extra_data_charges
       + total_long_distance_charges AS calculated_revenue
FROM services
WHERE total_charges IS NULL
   OR total_refunds IS NULL
   OR total_extra_data_charges IS NULL
   OR total_long_distance_charges IS NULL
   OR total_revenue IS NULL
   OR ABS(
       total_revenue -
       (total_charges - total_refunds
        + total_extra_data_charges
        + total_long_distance_charges)
   ) > 0.01;