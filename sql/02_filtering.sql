-- Customers paying the highest monthly charges

SELECT
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn
ORDER BY MonthlyCharges DESC;

-- Customers paying the lowest monthly charges

SELECT
    tenure,
    MonthlyCharges,
    Contract
FROM customer_churn
ORDER BY MonthlyCharges ASC;

-- Customers who pay more than $80 and churned

SELECT
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn
WHERE MonthlyCharges > 80
AND Churn = 'Yes';

-- Customers with Month-to-month or One year contracts

SELECT
    Contract,
    MonthlyCharges
FROM customer_churn
WHERE Contract = 'Month-to-month'
OR Contract = 'One year';

-- Customers with selected contract types

SELECT
    Contract,
    MonthlyCharges
FROM customer_churn
WHERE Contract IN
(
'Month-to-month',
'One year'
);

-- Customers paying between $50 and $70

SELECT
    MonthlyCharges,
    Contract
FROM customer_churn
WHERE MonthlyCharges
BETWEEN 50 AND 70;

-- Customers not using Fiber optic

SELECT
    InternetService,
    Churn
FROM customer_churn
WHERE InternetService
NOT IN ('Fiber optic');

-- Payment methods containing "check"

SELECT
    PaymentMethod
FROM customer_churn
WHERE PaymentMethod
LIKE '%check%';

-- High-value loyal customers

SELECT
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn
WHERE

tenure >= 24

AND

MonthlyCharges >= 70

AND

Churn = 'No';

-- Top 10 highest monthly charges

SELECT
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn
ORDER BY MonthlyCharges DESC
LIMIT 10;