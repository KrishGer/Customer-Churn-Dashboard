-- Project : Customer Churn Analysis
-- Objective : Analyze customer behavior and identify churn patterns

-- 1. Total Customers
-- Shows total number of customers  
select count(*) as Total_Customers from churn_data;

-- 2. Churn Count
-- Shows how many customers churned vs stayed
select churn, count(*)
from churn_data
group by churn;

-- 3. Avg Monthly Charges
-- Compares average charges between churned and non-churned customers 
select 
churn,
avg(MonthlyCharges) as avg_charges
from churn_data
group by churn;

-- 4. High Paying Customers 
select *
from churn_data
order by MonthlyCharges desc
limit 10;

-- 5. Churn Rate
select 
  round(
      sum(case when churn = 'Yes' then 1 else 0 end) * 100.0
      / count(*), 2
      ) as churn_rate_percentage
from churn_data;

-- 6. Churn by Contract Type
SELECT 
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data
GROUP BY Contract
ORDER BY churned_customers DESC;
-- Shows why customers leave

-- 7. Ranking Customers 
SELECT 
    customerID,
    MonthlyCharges,
    RANK() OVER (ORDER BY MonthlyCharges DESC) AS rank_by_charge
FROM churn_data;

-- 8. Top 5 Expensive Customers
select *
from churn_data
order by MonthlyCharges desc
limit 5;

-- 9. Churn by Payment Method 
SELECT 
    PaymentMethod,
    COUNT(*) AS total,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned
FROM churn_data
GROUP BY PaymentMethod;

-- 10. Avg Charges by Churn
SELECT 
    Churn,
    AVG(MonthlyCharges) AS avg_monthly,
    AVG(TotalCharges) AS avg_total
FROM churn_data
GROUP BY Churn;

-- 11. Top 3 Customers per Contract 
SELECT *
FROM (
    SELECT 
        customerID,
        Contract,
        MonthlyCharges,
        RANK() OVER (PARTITION BY Contract ORDER BY MonthlyCharges DESC) AS rnk
    FROM churn_data
) t
WHERE rnk <= 3;

-- 12. Senior Citizen Impact
SELECT 
    SeniorCitizen,
    COUNT(*) AS total,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned
FROM churn_data
GROUP BY SeniorCitizen;

-- 13. Churn Rate by Internet Service
SELECT 
    InternetService,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM churn_data
GROUP BY InternetService;

-- 14. Tenure Bucketing 
SELECT 
    CASE 
        WHEN tenure <= 12 THEN '0-1 Year'
        WHEN tenure <= 24 THEN '1-2 Years'
        WHEN tenure <= 48 THEN '2-4 Years'
        ELSE '4+ Years'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned
FROM churn_data
GROUP BY tenure_group;