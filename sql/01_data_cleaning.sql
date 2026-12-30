CREATE OR REPLACE VIEW customer_ops.vw_clean_customers AS
Select
  customerID,
  gender,
  CASE
    When SeniorCitizen = 1 THEN 'Yes'
    ELSE 'No'
  END as is_senior_citizen,
  partner,
  dependents,
  tenure,
  CASE
    WHEN tenure <= 6 THEN 'New'
    WHEN tenure BETWEEN  7 AND 12 THEN 'Developing'
    WHEN tenure BETWEEN  13 AND 24 THEN 'Established'
    ELSE 'loyal'
  END AS tenure_cohorts,
  PhoneService,
  MultipleLines,
  InternetService,
  OnlineSecurity,
  OnlineBackup,
  DeviceProtection,
  TechSupport,
  StreamingTV,
  StreamingMovies,
  CASE
    WHEN InternetService != 'No'
    AND TechSupport = 'No'
    AND OnlineSecurity ='No'
    Then 'Yes'
    else 'No'
  END AS is_unportected_internet,
  Contract,
  PaperlessBilling,
  PaymentMethod,
  MonthlyCharges,
  CASE
    WHEN MonthlyCharges < 35 THEN 'Low'
    WHEN MonthlyCharges BETWEEN 35 AND 70 THEN 'Medium'
    ELSE 'Hight'
  END AS MonthlyChargeTiers,
  coalesce(SAFE_CAST(TRIM(TotalCharges) as FLOAT64), 0.0) AS total_charges,
  Churn,
  Case
    WHEN Churn IS TRUE THEN 1
    ELSE 0 
    END AS churn_flag
FROM customer_ops.raw_telco_customers
order by customerID
