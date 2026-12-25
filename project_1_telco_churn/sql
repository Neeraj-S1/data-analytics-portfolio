USE telco_churn_db;
GO

-- 1. Confirm 7,043 rows and check for nulls in key metrics
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn_Flag = 1 THEN 1 ELSE 0 END) AS churned_customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn_Flag = 1 THEN 1 ELSE 0 END) / COUNT(*)
        AS DECIMAL(5, 2)
    ) AS overall_churn_rate_pct,
    CAST(
        SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END)
        AS DECIMAL(10, 2)
    ) AS churned_monthly_revenue_at_risk
FROM dbo.cleaned_telco_churn;

-- 2. Share of total customers by Churn_Flag
SELECT
    Churn_Flag,
    COUNT(*) AS customer_count,
    CAST(100.0 * COUNT(*) / SUM(COUNT(*)) OVER () AS DECIMAL(5, 2)) AS pct_of_total
FROM dbo.cleaned_telco_churn
GROUP BY Churn_Flag
ORDER BY Churn_Flag DESC;
