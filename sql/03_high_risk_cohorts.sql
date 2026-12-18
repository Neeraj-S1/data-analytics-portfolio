USE telco_churn_db;
GO

SELECT Top 10
    Contract,
    InternetService,
    Tenure_Group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn_Flag = 1 THEN 1 ELSE 0 END) AS churned_customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn_Flag = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5, 2)
    ) AS churn_rate_pct,
    CAST(
        SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END)
        AS DECIMAL(10, 2)
    ) AS churned_mrr
FROM dbo.cleaned_telco_churn
GROUP BY Contract, InternetService, Tenure_Group
HAVING COUNT(*) >= 50
ORDER BY churned_mrr DESC;