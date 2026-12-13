SELECT * FROM bank_churn_db.customers;
USE bank_churn_db;

-- 1. Executive KPI Summary: Existing vs. Attrited
SELECT 
    Attrition_Flag,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_of_base,
    ROUND(AVG(Credit_Limit), 2) AS avg_credit_limit,
    ROUND(AVG(Total_Trans_Amt), 2) AS avg_trans_amt,
    ROUND(AVG(Total_Trans_Ct), 1) AS avg_trans_ct,
    ROUND(AVG(Avg_Utilization_Ratio) * 100, 2) AS avg_utilization_pct
FROM customers
GROUP BY Attrition_Flag;

-- 2. Churn Rate by Transaction Frequency Tier (Core Behavioral Driver)
SELECT 
    CASE 
        WHEN Total_Trans_Ct < 40 THEN '1. Low (<40 txns)'
        WHEN Total_Trans_Ct BETWEEN 40 AND 69 THEN '2. Medium (40-69 txns)'
        WHEN Total_Trans_Ct BETWEEN 70 AND 99 THEN '3. High (70-99 txns)'
        ELSE '4. Very High (100+ txns)'
    END AS trans_tier,
    COUNT(*) AS customers,
    SUM(Churn_Flag) AS churned,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(Total_Trans_Amt), 2) AS avg_annual_spend
FROM customers
GROUP BY trans_tier
ORDER BY trans_tier;

-- 3. Service Friction: Churn Rate by Contacts Count (Last 12 Months)
SELECT 
    Contacts_Count_12_mon,
    COUNT(*) AS customers,
    SUM(Churn_Flag) AS churned,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct
FROM customers
GROUP BY Contacts_Count_12_mon
ORDER BY Contacts_Count_12_mon;

-- 4. Card Category & Annual Spend Lost to Churn
SELECT 
    Card_Category,
    COUNT(*) AS total_customers,
    SUM(Churn_Flag) AS churned_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn_Flag = 1 THEN Total_Trans_Amt ELSE 0 END), 2) AS lost_annual_spend
FROM customers
GROUP BY Card_Category
ORDER BY lost_annual_spend DESC;

-- 5. Actionable Retention List: Top 25 High-Value Existing Customers at Risk
WITH high_risk_active AS (
    SELECT 
        CLIENTNUM,
        Income_Category,
        Card_Category,
        Credit_Limit,
        Total_Trans_Ct,
        Total_Trans_Amt,
        Contacts_Count_12_mon,
        Months_Inactive_12_mon,
        Avg_Utilization_Ratio,
        RANK() OVER (ORDER BY Credit_Limit DESC, Total_Trans_Amt DESC) AS priority_rank
    FROM customers
    WHERE Churn_Flag = 0
      AND Contacts_Count_12_mon >= 3
      AND Months_Inactive_12_mon >= 3
      AND Avg_Utilization_Ratio < 0.10
)
SELECT *
FROM high_risk_active
WHERE priority_rank <= 25;