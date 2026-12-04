----- Project: Telecom Customer Churn Analysis
----- Database: PostgreSQL
----- Create the database separately:
----- CREATE DATABASE telecom_churn_analysis;

-- Connect to telecom_churn_analysis before creating tables.
SELECT current_database();


-- 1. Customer demographics

CREATE TABLE demographics(
	customer_id VARCHAR(20) PRIMARY KEY,
	count INTEGER NOT NULL CHECK(count=1),
	gender VARCHAR(7) NOT NULL CHECK(gender IN('Male','Female')),
	age INTEGER NOT NULL CHECK(age>=0),
	under_30 BOOLEAN NOT NULL,
	senior_citizen BOOLEAN NOT NULL,
	married BOOLEAN NOT NULL,
	dependents BOOLEAN NOT NULL,
	no_of_dependents INTEGER NOT NULL CHECK(no_of_dependents>=0));

----- 2. Population details

CREATE TABLE population (
    id INTEGER NOT NULL UNIQUE,
    zip_code VARCHAR(5) PRIMARY KEY,
    population INTEGER NOT NULL CHECK (population >= 0)
);

----- 3. Staging table for population data
----- Population values contain comma separators.
----- Import them as text before converting to integers.

CREATE TABLE population_staging (
    id INTEGER,
    zip_code VARCHAR(5),
    population TEXT
);

SELECT population, REPLACE(population,',','') as cleaned_population 
FROM population_staging;

SELECT population, CAST(REPLACE(population,',','') AS integer) AS cleaned_population 
FROM population_staging;

---- Clean and transfer population data

INSERT INTO population(id,zip_code,population)
SELECT id,zip_code,CAST(REPLACE(population,',','') AS integer)
FROM population_staging;

---- 4. Customer locations

CREATE TABLE locations(
	location_id VARCHAR(20)  PRIMARY KEY,
	customer_id VARCHAR(20) UNIQUE NOT NULL REFERENCES demographics(customer_id),
	count INTEGER NOT NULL CHECK(count=1),
	country VARCHAR(20) NOT NULL,
	state VARCHAR(20) NOT NULL,
	city VARCHAR(50) NOT NULL,
	zip_code VARCHAR(5) NOT NULL REFERENCES population(zip_code),
	lat_long VARCHAR(50) NOT NULL ,
	latitude DECIMAL(10,6) NOT NULL CHECK(latitude BETWEEN -90 AND 90),
	longitude DECIMAL(10,6) NOT NULL CHECK(longitude BETWEEN -180 AND 180)
);

---- 5. Customer services and billing

CREATE TABLE services (
    service_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL UNIQUE REFERENCES demographics(customer_id),
    count INTEGER NOT NULL CHECK (count = 1),
    quarter VARCHAR(2) NOT NULL CHECK (quarter IN ('Q1', 'Q2', 'Q3', 'Q4')),
    referred_a_friend BOOLEAN NOT NULL,
    no_of_referrals INTEGER NOT NULL CHECK (no_of_referrals >= 0),
    tenure_in_months INTEGER NOT NULL CHECK (tenure_in_months >= 0),
    offer VARCHAR(20) NOT NULL,
    phone_service BOOLEAN NOT NULL,
    avg_monthly_long_distance_charges DECIMAL(10,2) NOT NULL CHECK (avg_monthly_long_distance_charges >= 0),
    multiple_lines BOOLEAN NOT NULL,
    internet_service BOOLEAN NOT NULL,
    internet_type VARCHAR(30) NOT NULL,
    avg_monthly_gb_download INTEGER NOT NULL CHECK (avg_monthly_gb_download >= 0),
    online_security BOOLEAN NOT NULL,
    online_backup BOOLEAN NOT NULL,
    device_protection_plan BOOLEAN NOT NULL,
    premium_tech_support BOOLEAN NOT NULL,
    streaming_tv BOOLEAN NOT NULL,
    streaming_movies BOOLEAN NOT NULL,
    streaming_music BOOLEAN NOT NULL,
    unlimited_data BOOLEAN NOT NULL,
    contract VARCHAR(30) NOT NULL,
    paperless_billing BOOLEAN NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    monthly_charge DECIMAL(10,2) NOT NULL,
    total_charges DECIMAL(12,2) NOT NULL,
    total_refunds DECIMAL(12,2) NOT NULL CHECK (total_refunds >= 0),
	total_extra_data_charges INTEGER NOT NULL CHECK (total_extra_data_charges >= 0),
    total_long_distance_charges DECIMAL(12,2) NOT NULL CHECK (total_long_distance_charges >= 0),
    total_revenue DECIMAL(12,2) NOT NULL
);

---- 6. Customer status and churn information


CREATE TABLE status (
    status_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL UNIQUE REFERENCES demographics(customer_id),
    count INTEGER NOT NULL CHECK (count = 1),
    quarter VARCHAR(2) NOT NULL CHECK (quarter IN ('Q1', 'Q2', 'Q3', 'Q4')),
    satisfaction_score INTEGER NOT NULL CHECK (satisfaction_score BETWEEN 1 AND 5),
    customer_status VARCHAR(20) NOT NULL,
    churn_label BOOLEAN NOT NULL,
    churn_value INTEGER NOT NULL CHECK (churn_value IN (0, 1)),
    churn_score INTEGER NOT NULL CHECK (churn_score BETWEEN 0 AND 100),
    cltv INTEGER NOT NULL CHECK (cltv >= 0),
    churn_category VARCHAR(50),
    churn_reason VARCHAR(255)
);

