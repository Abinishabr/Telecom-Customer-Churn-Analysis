-- Project: Telecom Customer Churn Analysis
-- Purpose: Explore customer data and calculate key metrics

-- 1. Create a consolidated analytical view
CREATE OR REPLACE VIEW churn_analysis AS
SELECT
    d.customer_id,
    d.age,
    s.tenure_in_months,
    s.contract,
    s.internet_service,
    s.internet_type,
    s.online_security,
    s.premium_tech_support,
    s.monthly_charge,
    s.total_revenue,
    st.customer_status,
    st.churn_value,
    st.churn_category,
    st.churn_reason
FROM demographics d
JOIN services s ON d.customer_id = s.customer_id
JOIN status st ON d.customer_id = st.customer_id;

-- 2. Validate the view: each customer should appear exactly once
-- Result: 7043 records, 7043 unique customers
SELECT COUNT(*) AS total_records,
       COUNT(DISTINCT customer_id) AS unique_customers
FROM churn_analysis;

-- 3. Overall business KPIs
SELECT
    COUNT(*) AS total_customers,
    SUM(churn_value) AS churned_customers,
    COUNT(*) - SUM(churn_value) AS non_churned_customers,
    ROUND(AVG(churn_value) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(AVG(monthly_charge), 2) AS avg_monthly_charge,
    ROUND(AVG(tenure_in_months), 2) AS avg_tenure_months
FROM churn_analysis;

-- 4. Customer status distribution
SELECT
    customer_status,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM churn_analysis), 2) AS customer_percentage
FROM churn_analysis
GROUP BY customer_status
ORDER BY total_customers DESC;
