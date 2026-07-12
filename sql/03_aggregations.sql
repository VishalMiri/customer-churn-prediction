-- Average monthly charge

SELECT
    ROUND(AVG(MonthlyCharges),2) AS Average_Monthly_Charge
FROM customer_churn;

-- Average customer tenure

SELECT
    ROUND(AVG(tenure),2) AS Average_Tenure
FROM customer_churn;

-- Highest monthly charge

SELECT
    MAX(MonthlyCharges) AS Highest_Monthly_Charge
FROM customer_churn;

-- Lowest monthly charge

SELECT
    MIN(MonthlyCharges) AS Lowest_Monthly_Charge
FROM customer_churn;

-- Total monthly revenue

SELECT
    ROUND(SUM(MonthlyCharges),2) AS Total_Monthly_Revenue
FROM customer_churn;

-- Average monthly charges of churned customers

SELECT
    ROUND(AVG(MonthlyCharges),2) AS Avg_Churned_Customer_Charges
FROM customer_churn
WHERE Churn = 'Yes';

-- Average monthly charges of retained customers

SELECT
    ROUND(AVG(MonthlyCharges),2) AS Avg_Retained_Customer_Charges
FROM customer_churn
WHERE Churn = 'No';

-- Monthly revenue from churned customers

SELECT
    ROUND(SUM(MonthlyCharges),2) AS Churn_Revenue
FROM customer_churn
WHERE Churn = 'Yes';

-- Average tenure of churned customers

SELECT
    ROUND(AVG(tenure),2) AS Avg_Churned_Tenure
FROM customer_churn
WHERE Churn = 'Yes';

-- Average tenure of retained customers

SELECT
    ROUND(AVG(tenure),2) AS Avg_Retained_Tenure
FROM customer_churn
WHERE Churn = 'No';

-- Overall churn rate

SELECT
    ROUND(
        100.0 * SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM customer_churn;

-- Customer retention rate

SELECT
    ROUND(
        100.0 * SUM(CASE WHEN Churn='No' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Retention_Rate
FROM customer_churn;