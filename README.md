# Telecom Customer Operations & Churn Analytics Pipeline

An end-to-end Business Intelligence pipeline analyzing **7,043 telecom customer records** to identify revenue leakage drivers, evaluate the retention impact of technical support, and surface an actionable high-risk customer watchlist.

## Business Problem & Goals
In telecom and subscription operations, retaining existing customers is far cheaper than acquiring new ones. This project answers four core operational questions:
1. What is the overall churn rate and total Monthly Recurring Revenue (MRR) lost to churn?
2. How does churn vary by **Contract Type** and **Payment Method**?
3. Does **Tech Support** measurably reduce churn among internet subscribers?
4. Which **tenure cohort** experiences the sharpest customer drop-off?

## Tech Stack & Architecture
- **Data Warehouse & Cleaning:** Google BigQuery (Sandbox), SQL (`vw_clean_customers`)
- **ETL & Data Modeling:** Power BI Desktop, Power Query (Star Schema)
- **Analytics & KPIs:** DAX (dedicated `_Measures` table)

```text
Kaggle CSV → BigQuery (raw_telco_customers) → SQL View (vw_clean_customers)
     ↓
Power BI Star Schema & DAX → 2-Page Interactive Dashboard
```

### Page 1: Executive Churn & Revenue Overview
![Executive Churn Overview](assets/page1_executive_overview.png)

### Page 2: Support Services & Customer Risk Segmentation
![Support & Risk Analysis](assets/page2_support_risk_analysis.png)
