USE telco_churn_db;
GO

WITH segment_metrics AS (
    SELECT
        'Contract' AS dimension_name,
        Contract AS segment_value,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn_Flag = 1 THEN 1 ELSE 0 END) AS churned_customers,
        SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END) AS churned_mrr
    FROM dbo.cleaned_telco_churn
    GROUP BY Contract

    UNION ALL

    SELECT
        'Tenure_Group',
        Tenure_Group,
        COUNT(*),
        SUM(CASE WHEN Churn_Flag = 1 THEN 1 ELSE 0 END),
        SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END)
    FROM dbo.cleaned_telco_churn
    GROUP BY Tenure_Group

    UNION ALL

    SELECT
        'InternetService',
        InternetService,
        COUNT(*),
        SUM(CASE WHEN Churn_Flag = 1 THEN 1 ELSE 0 END),
        SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END)
    FROM dbo.cleaned_telco_churn
    GROUP BY InternetService
)
SELECT
    dimension_name,
    segment_value,
    total_customers,
    churned_customers,
    CAST(100.0 * churned_customers / NULLIF(total_customers, 0) AS DECIMAL(5, 2)) AS churn_rate_pct,
    CAST(churned_mrr AS DECIMAL(10, 2)) AS churned_mrr
FROM segment_metrics
ORDER BY dimension_name, churn_rate_pct DESC;