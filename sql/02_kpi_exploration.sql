-- Overall Churn Rate & Monthly Recurring Revenue (MRR) Lost.
SELECT
  COUNT(*) AS total_customers,
  SUM(churn_flag) AS churned_customers,
  ROUND(SAFE_DIVIDE(SUM(churn_flag), count(*))*100, 2) overall_pct,
  ROUND(SUM(MonthlyCharges), 2) AS total_mrr,
  ROUND(SUM(
    CASE WHEN churn_flag = 1
    THEN MonthlyCharges
    ELSE 0
    END
  ), 2) AS mrr_lost
FROM automated-customer-operations.customer_ops.vw_clean_customers;

-- Churn Rate by Contract type & Payment method.
SELECT
  Contract,
  PaymentMethod, 
  COUNT(*) AS total_customers,
  SUM(churn_flag) AS churned_customers,
  ROUND(SAFE_DIVIDE(
    SUM(churn_flag),
    COUNT(*)
  )* 100, 2) 
  AS churn_pct,
  ROUND(SUM(
    CASE WHEN churn_flag = 1
    THEN MonthlyCharges
    ELSE 0
    END
  ), 2) 
  AS mrr_lost
  
FROM `customer_ops.vw_clean_customers`
GROUP BY Contract, PaymentMethod
ORDER BY churn_pct DESC;

-- Does Tech Support Reduce Churn? (Internet Customers Only)
SELECT
  TechSupport,
  COUNT(*) AS total_customers,
  SUM(churn_flag) AS churned_customers,
  ROUND(SAFE_DIVIDE(
    SUM(churn_flag),
    COUNT(*)) * 100, 2)
  AS churn_pct
FROM `customer_ops.vw_clean_customers`
WHERE InternetService != 'No'
GROUP BY TechSupport
ORDER BY churn_pct DESC;

-- Which Tenure Cohort Experiences the Sharpest Drop-Off?
SELECT
  tenure_cohorts, 
  COUNT(*) AS total_customers, 
  SUM(churn_flag) AS churned_customers,
  ROUND(SAFE_DIVIDE(
    SUM(churn_flag),
    COUNT(*)) * 100, 2)
  AS churn_pct,
  ROUND(SUM(
    CASE WHEN churn_flag = 1
    THEN MonthlyCharges
    ELSE 0
    END
  ), 2) 
  AS mrr_lost
FROM `customer_ops.vw_clean_customers`
GROUP BY tenure_cohorts
ORDER BY mrr_lost;