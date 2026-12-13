# Credit Card Spend & Customer Churn Analytics

An end-to-end data analytics project diagnosing the behavioral drivers of credit card attrition across **10,127 customer accounts** using **Python, MySQL, and Power BI**. The analysis quantifies **$5.04M in lost annual spend** and delivers a prioritized outreach list of **562 high-risk active accounts** representing **$2.52M in spend at risk**.

---

## Business Problem
A retail bank is experiencing a **16.07% credit card churn rate** (1,627 attrited customers). Rather than relying on static demographic profiles, this project identifies the exact behavioral early-warning signals—transaction frequency, service friction, inactivity, and credit utilization—to help retention teams intervene before high-value cardholders close their accounts.

---

## Tech Stack & Workflow
* **Python (Pandas, Matplotlib/Seaborn):** Data profiling, removal of Naive Bayes artifact columns, binary target encoding (`Churn_Flag`), exploratory data analysis (EDA), and export of `BankChurners_cleaned.csv`.
* **MySQL (`bank_churn_db`):** Relational schema design, data ingestion validation (10,127 rows), and 5 analytical SQL queries utilizing `CASE` bucketing, window functions (`OVER()`), and CTEs with `RANK()` to isolate top at-risk accounts.
* **Power BI Desktop:** Star-ready data modeling, a dedicated `_Measures` table with 11 DAX measures, 3 calculated segmentation columns, and an interactive 2-page executive dashboard.

---

## Key Findings

| Metric | Existing Customers (8,500) | Attrited Customers (1,627) | Insight |
| :--- | :---: | :---: | :--- |
| **Share of Base** | 83.93% | 16.07% | 1 in 6 cardholders churned |
| **Avg Annual Spend** | $4,655 | $3,095 | Attrited accounts spend 33.5% less |
| **Avg Annual Transactions** | 68.7 | 44.9 | Engagement drops sharply before exit |
| **Avg Utilization Ratio** | 29.6% | 16.2% | Low utilization signals card abandonment |

1. **Transaction Frequency Is the Strongest Retention Anchor:**
   * Customers with **<40 annual transactions** churn at **30.08%**, and those with **40–69 transactions** churn at **26.08%**.
   * Once cardholders cross **70–99 transactions**, churn collapses to **3.09%**, and hits **0.00%** for **100+ transactions** (687 customers, 0 churn).
2. **Service Friction Drives Complete Attrition:**
   * Churn scales steadily with support contacts—from **1.75%** (0 contacts) to **20.15%** (3 contacts) and **33.52%** (5 contacts).
   * Customers reaching **6 contacts in 12 months** experience **100.00% churn** (54 out of 54).
3. **Proactive Retention Opportunity ($2.52M at Risk):**
   * Filtering active accounts for early-warning criteria (`Contacts >= 3`, `Months Inactive >= 3`, `Utilization < 10%`) isolates **562 High-Risk Active customers** with an average credit limit of **$14,850** and **$2.52M** in annual spend at risk.

---

## Dashboard Preview

### Page 1: Executive Churn Overview
*Tracks portfolio KPIs, slicers (Card Category, Income, Gender), churn by transaction tier and service contacts, lost spend by card tier, and utilization distribution.*

![Executive Overview](dashboards/executive_overview.png)

### Page 2: Behavioral Drivers & Proactive Retention Action List
*Visualizes spend vs. transaction clusters across all 10,127 accounts and provides a credit-limit-prioritized outreach table for the 562 high-risk active customers.*

![Retention Action List](dashboards/retention_action_list.png)

---

## Business Recommendations
* **Habit-Building Campaigns (40 → 70 Txns):** Trigger automated cashback or milestone offers for customers sitting in the 40–69 transaction band to push them past the 70-transaction retention threshold.
* **3-Contact Escalation Protocol:** Flag any cardholder logging their 3rd support contact within 12 months for dedicated resolution—before friction compounds into the 5–6 contact attrition cliff.
* **Targeted High-Limit Outreach:** Deploy retention offers immediately to the top credit-limit accounts ($34.5K limit tier) surfaced in the Power BI Action List and SQL Query 5.

---

## Repository Structure
```text
├── data/
│   ├── BankChurners.csv               # Raw Kaggle dataset (10,127 rows)
│   └── BankChurners_cleaned.csv       # Cleaned dataset with Churn_Flag (22 cols)
├── notebooks/
│   └── 01_eda_and_cleaning.ipynb      # Python data cleaning & EDA charts
├── sql/
│   └── 02_mysql_analysis.sql          # Schema + 5 analytical SQL queries
├── dashboard/
│   ├── Credit_Card_Churn_Dashboard.pbix
│   ├── executive_overview.png
│   └── retention_action_list.png
└── README.md
