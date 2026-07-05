SELECT Occupation, 
       ROUND(AVG(Annual_Income), 2) AS Avg_Income
FROM customer_profile
GROUP BY Occupation
ORDER BY Avg_Income DESC;
SELECT c.Customer_ID, c.Age, c.Occupation, cb.Outstanding_Balance
FROM customer_profile c
JOIN credit_bureau cb ON c.Customer_ID = cb.Customer_ID
ORDER BY cb.Outstanding_Balance DESC
LIMIT 10;
SELECT 
    Missed_Payments,
    COUNT(*) AS Total_Loans,
    SUM(Default_Flag) AS Total_Defaults,
    ROUND(SUM(Default_Flag) / COUNT(*) * 100, 2) AS Default_Percentage
FROM loan_application
GROUP BY Missed_Payments
ORDER BY Missed_Payments ASC;
SELECT 
    CASE 
        WHEN Credit_Utilization_Rate < 0.3 THEN 'Low (<30%)'
        WHEN Credit_Utilization_Rate BETWEEN 0.3 AND 0.7 THEN 'Medium (30–70%)'
        ELSE 'High (>70%)'
    END AS Utilization_Level,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Credit_Utilization_Rate)*100,2) AS Avg_Utilization_Percent
FROM credit_bureau
GROUP BY Utilization_Level
ORDER BY Avg_Utilization_Percent DESC;
SELECT 
    c.State,
    ROUND(AVG(cb.External_Score), 2) AS Avg_External_Score
FROM customer_profile c
JOIN credit_bureau cb ON c.Customer_ID = cb.Customer_ID
GROUP BY c.State
ORDER BY Avg_External_Score DESC;
SELECT 
    COUNT(*) AS Total_Repayments,
    SUM(Default_Flag) AS Total_Defaults,
    ROUND(SUM(Default_Flag) / COUNT(*) * 100, 2) AS Default_Rate_Percentage,
    ROUND(AVG(Days_Past_Due), 2) AS Avg_Days_Past_Due
FROM repayment_history;
SELECT 
    Year,
    ROUND(AVG(Unemployment_Rate), 2) AS Avg_Unemployment_Rate,
    ROUND(AVG(Inflation_Rate), 2) AS Avg_Inflation_Rate,
    ROUND(AVG(Repo_Rate), 2) AS Avg_Repo_Rate
FROM economic_indicators
GROUP BY Year
ORDER BY Year;
SELECT 
    ROUND(AVG(Payment_Amount), 2) AS Avg_Payment_Amount,
    ROUND(AVG(Due_Amount), 2) AS Avg_Due_Amount,
    ROUND((AVG(Payment_Amount) / AVG(Due_Amount)) * 100, 2) AS Payment_to_Due_Percentage
FROM loan_application;