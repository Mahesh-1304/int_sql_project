# 📊 Intermediate SQL - Sales Analysis

## 📌 Overview
Analysis of customer behavior, retention, and lifetime value for an **e-commerce company** to improve customer retention and maximize revenue.

---

## 💡 Business Questions
1. **Customer Segmentation:** Who are our most valuable customers?  
2. **Cohort Analysis:** How do different customer groups generate revenue over time?  
3. **Retention Analysis:** Which customers are at risk of churn or haven’t purchased recently?  

---

## 🛠️ Analysis Approach

### 1️⃣ Customer Segmentation Analysis
- Categorized customers based on **total lifetime value (LTV)**  
- Assigned segments: **High, Mid, Low-value customers**  
- Calculated revenue contributions by segment  

🖥️ **Query:** [1-customer_segmentation.sql](/1-Coustomer_segmentation.sql)  

📈 **Visualization:**  
<img src="image/1_customer_segementation.png" width="55%">  

📊 **Key Findings:**  
- High-value (25% customers) → **66% of revenue ($135.4M)**  
- Mid-value (50% customers) → **32% of revenue ($66.6M)**  
- Low-value (25% customers) → **2% of revenue ($4.3M)**  

💡 **Business Insights:**  
- High-Value → Launch **premium membership** program for 12,372 VIP customers  
- Mid-Value → Create **upgrade promotions** to push mid-value → high-value  
- Low-Value → Run **re-engagement campaigns** and discounts  

---

### 2️⃣ Cohort Analysis
- Tracked **revenue & customers** grouped by year of first purchase  
- Measured **retention performance per cohort**  

🖥️ **Query:** [2-cohort_analysis.sql](/2-cohort_analysis.sql)  

📈 **Visualization:**  
<img src="image/2_cohort_analysis.png" width ='50%' >


📊 **Key Findings:**  
- **Revenue per customer declining** over time  
- 2022–2024 cohorts performing **worse than earlier cohorts**  
- Net revenue rise is due to **larger customer base, not higher LTV**  

💡 **Business Insights:**  
- Declining **LTV** signals decreasing value extraction from customers  
- **2023 customer acquisition dropped** → red flag for future growth  
- Without retention focus, revenue is at **risk of decline**  

---

### 3️⃣ Customer Retention Analysis
- Identified **at-risk customers** likely to churn  
- Analyzed **last purchase patterns**  
- Measured **cohort-level retention rates**  

🖥️ **Query:** [3-retention_analysis.sql](/3-retention_analysis.sql)  

📈 **Visualization:**  
<img src="image/3_customer_churn_cohort_year.png" width="55%">  

📊 **Key Findings:**  
- Churn stabilizes at **~90% after 2–3 years**  
- Retention consistently low (8–10%) across all cohorts  
- Newer cohorts show **similar churn trajectories**  

💡 **Business Insights:**  
- Boost **early engagement** (onboarding, loyalty rewards, personalized offers)  
- Run **win-back campaigns** for high-value churned customers  
- Use **churn prediction models** to intervene proactively  

---

## 🚀 Strategic Recommendations

### 1. Customer Value Optimization
- Launch **VIP program** for high-value customers (66% revenue)  
- Upsell mid-value customers → potential to double revenue  
- Re-engage low-value customers with targeted campaigns  

### 2. Cohort Performance
- Focus on **2022–2024 cohorts** with re-engagement and loyalty programs  
- Replicate successful **2016–2018 cohort strategies**  
- Stabilize revenue with **subscription/loyalty offerings**  

### 3. Retention & Churn Prevention
- Strengthen **first 1–2 years engagement**  
- Invest in **targeted win-back campaigns**  
- Deploy **proactive churn intervention system**  

---

## ⚙️ Technical Details
- **Database:** PostgreSQL  
- **Tools:** DBeaver, pgAdmin  
- **Visualization:** Power BI / Excel / Matplotlib  

---