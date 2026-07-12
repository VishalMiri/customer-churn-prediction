-- Contract-wise churn rate

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY Contract
ORDER BY Churn_Rate DESC;

-- Internet service churn rate

SELECT
    InternetService,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY InternetService
ORDER BY Churn_Rate DESC;

-- Payment method churn rate

SELECT
    PaymentMethod,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

-- Churn by senior citizen

SELECT
    SeniorCitizen,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY SeniorCitizen;

-- Churn by partner status

SELECT
    Partner,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY Partner;

-- Churn by dependents

SELECT
    Dependents,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY Dependents;

-- Monthly revenue at risk

SELECT
    ROUND(SUM(MonthlyCharges),2) AS Monthly_Revenue_At_Risk
FROM customer_churn
WHERE Churn='Yes';

-- High-risk segment

SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY Contract, InternetService, PaymentMethod
ORDER BY Customers DESC;

-- Loyal customers

SELECT
    COUNT(*) AS Loyal_Customers
FROM customer_churn
WHERE tenure >= 60
AND Churn='No';

-- Customers who churned within first year

SELECT
    COUNT(*) AS Early_Churn
FROM customer_churn
WHERE tenure <= 12
AND Churn='Yes';

-- Compare monthly charges

SELECT
    Churn,
    ROUND(AVG(MonthlyCharges),2) AS Average_Monthly_Charge
FROM customer_churn
GROUP BY Churn;

-- Compare tenure

SELECT
    Churn,
    ROUND(AVG(tenure),2) AS Average_Tenure
FROM customer_churn
GROUP BY Churn;

-- Revenue by contract

SELECT
    Contract,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customer_churn
GROUP BY Contract
ORDER BY Revenue DESC
LIMIT 5;

-- Highest churn segments

SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn='Yes'
GROUP BY Contract, InternetService, PaymentMethod
ORDER BY Churned_Customers DESC
LIMIT 10;