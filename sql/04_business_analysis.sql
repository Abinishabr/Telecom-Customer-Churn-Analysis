
-- Project: Telecom Customer Churn Analysis
-- Purpose: Identify churn patterns and retention opportunities


-- Q1. Churn by contract type

SELECT
	contract,COUNT(*) AS total_customers,SUM(churn_value) AS churned_customers,
	ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct
FROM churn_analysis
GROUP BY contract
ORDER BY churn_rate_pct DESC;


-- Q2. Churn by customer tenure

WITH tenure_groups AS (
    SELECT
        churn_value,
        CASE
            WHEN tenure_in_months <= 6 THEN '0-6 months'
            WHEN tenure_in_months <= 12 THEN '7-12 months'
            WHEN tenure_in_months <= 24 THEN '13-24 months'
            WHEN tenure_in_months <= 48 THEN '25-48 months'
            ELSE '49+ months'
        END AS tenure_group,
        tenure_in_months
    FROM churn_analysis
)
SELECT
    tenure_group,COUNT(*) AS total_customers,SUM(churn_value) AS churned_customers,
    ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct
FROM tenure_groups
GROUP BY tenure_group
ORDER BY MIN(tenure_in_months);


-- Q3. Churn by age group

WITH age_groups AS (
    SELECT
        age,
        churn_value,
        CASE
            WHEN age < 30 THEN 'Under 30'
            WHEN age < 45 THEN '30-44'
            WHEN age < 60 THEN '45-59'
            WHEN age < 65 THEN '60-64'
            ELSE '65+'
        END AS age_group
    FROM churn_analysis
)
SELECT
    age_group,COUNT(*) AS total_customers,SUM(churn_value) AS churned_customers,
    ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct
FROM age_groups
GROUP BY age_group
ORDER BY MIN(age);


-- Q4. Churn by internet service type

SELECT
    internet_type,COUNT(*) AS total_customers,SUM(churn_value) AS churned_customers,
    ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(monthly_charge), 2) AS avg_monthly_charge
FROM churn_analysis
GROUP BY internet_type
ORDER BY churn_rate_pct DESC;


-- Q5. Churn by monthly charge group

WITH charge_groups AS (
    SELECT
        monthly_charge,
        churn_value,
        CASE
            WHEN monthly_charge < 30 THEN 'Below $30'
            WHEN monthly_charge < 60 THEN '$30-$59.99'
            WHEN monthly_charge < 90 THEN '$60-$89.99'
            ELSE '$90 and above'
        END AS charge_group
    FROM churn_analysis
)
SELECT
    charge_group,COUNT(*) AS total_customers,SUM(churn_value) AS churned_customers,
    ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct
FROM charge_groups
GROUP BY charge_group
ORDER BY MIN(monthly_charge);


-- Q6. Churn by online security and technical support
-- Include only customers with internet service.

SELECT
    'Online Security' AS service_name,online_security AS subscribed,
    COUNT(*) AS total_customers,SUM(churn_value) AS churned_customers,
    ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct
FROM churn_analysis
WHERE internet_service = TRUE
GROUP BY online_security

UNION ALL

SELECT
    'Premium Tech Support',premium_tech_support,COUNT(*),
    SUM(churn_value),ROUND(AVG(churn_value) * 100, 2)
FROM churn_analysis
WHERE internet_service = TRUE
GROUP BY premium_tech_support

ORDER BY service_name, subscribed DESC;


-- Q7. Main reasons for customer churn

-- Churn categories

SELECT
    churn_category,COUNT(*) AS churned_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM churn_analysis
         WHERE churn_value = 1),
        2
    ) AS percentage_of_churn
FROM churn_analysis
WHERE churn_value = 1
GROUP BY churn_category
ORDER BY churned_customers DESC;


-- Top 5 specific churn reasons

SELECT
    churn_reason,
    COUNT(*) AS churned_customers
FROM churn_analysis
WHERE churn_value = 1
GROUP BY churn_reason
ORDER BY churned_customers DESC, churn_reason
LIMIT 5;


-- Q8. Churn by contract and internet service
-- Identify customer segments with concentrated churn.

SELECT
    contract,
    internet_type,
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct
FROM churn_analysis
GROUP BY contract, internet_type
ORDER BY churn_rate_pct DESC;


-- Q9. Financial exposure associated with churn
-- Historical revenue is not actual revenue lost.
-- Annualized exposure assumes unchanged monthly charges.

SELECT
    COUNT(*) AS churned_customers,
    ROUND(SUM(total_revenue), 2) AS historical_revenue,
    ROUND(SUM(monthly_charge), 2) AS monthly_charge_exposure,
    ROUND(SUM(monthly_charge) * 12, 2) AS annualized_charge_exposure
FROM churn_analysis
WHERE churn_value = 1;
