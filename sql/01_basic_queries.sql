-- View the first 10 customer records

SELECT * 
FROM customer_churn LIMIT 10;

-- View all customer records

SELECT *
FROM customer_churn;

-- Display important customer details

SELECT
    gender,
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn;

-- Total number of customers

SELECT COUNT(*) AS Total_Customers
FROM customer_churn;

-- Number of churned customers

SELECT COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn = 'Yes';

-- Number of retained customers

SELECT COUNT(*) AS Retained_Customers
FROM customer_churn
WHERE Churn = 'No';

-- Available contract types

SELECT DISTINCT Contract
FROM customer_churn;

-- Available payment methods

SELECT DISTINCT PaymentMethod
FROM customer_churn;

-- Customers paying more than $100/month

SELECT
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn
WHERE MonthlyCharges > 100;

-- Customers with tenure of at least 60 months

SELECT
    tenure,
    Contract,
    MonthlyCharges,
    Churn
FROM customer_churn
WHERE tenure >= 60;