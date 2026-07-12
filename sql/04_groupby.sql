-- Number of customers by contract type

SELECT
    Contract,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY Contract;

-- Average monthly charge by contract

SELECT
    Contract,
    ROUND(AVG(MonthlyCharges),2) AS Average_Monthly_Charge
FROM customer_churn
GROUP BY Contract;

-- Churned customers by contract

SELECT
    Contract,
    COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY Contract;

-- Customers by internet service

SELECT
    InternetService,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY InternetService;

-- Churn by internet service

SELECT
    InternetService,
    COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY InternetService;

-- Churn by payment method

SELECT
    PaymentMethod,
    COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY PaymentMethod;

-- Average tenure by contract

SELECT
    Contract,
    ROUND(AVG(tenure),2) AS Average_Tenure
FROM customer_churn
GROUP BY Contract;

-- Monthly revenue by contract

SELECT
    Contract,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customer_churn
GROUP BY Contract;

-- Revenue by internet service

SELECT
    InternetService,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customer_churn
GROUP BY InternetService;

-- Customer count by gender

SELECT
    gender,
    COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY gender;

-- Churn by gender

SELECT
    gender,
    COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY gender;

-- Contract types with more than 1000 customers

SELECT
    Contract,
    COUNT(*) AS Customers
FROM customer_churn
GROUP BY Contract
HAVING COUNT(*) > 1000;

-- Churn rate by contract type

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY Contract;

-- Churn rate by payment method

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;