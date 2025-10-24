# Intermediate SQL - Sales Analysis

## Overview

This analysis examines customer behavior, profitability, and sales performance using SQL queries. The study covers customer segmentation, cohort trends, retention patterns, regional performance, and demographic insights to identify revenue opportunities and address operational challenges.

**Key Metrics Analyzed:**

- Customer Lifetime Value (LTV)
- Revenue & Profit by Segment
- Churn & Retention Rates
- Geographic Performance
- Demographic Profitability

## Business Questions

1. **Customer Segmentation Analysis:** What is the lifetime value of our customers?
2. **Cohort Analysis:** How do different customer groups generate revenue over time?
3. **Customer Retention:** What are our customer churn patterns and retention rates across cohorts?
4. **Regional Sales Performance:** Which geographic regions are most profitable and where are we losing money?
5. **Demographic Sales & Profitability:** Which customer demographics drive the most revenue and profit?

## Analysis Approach

### 1. Customer Segmentation Analysis

- Categorized customers based on total lifetime value (LTV)
- Assigned customers to High, Mid, and Low-value segments
- Calculated key metrics: total revenue

Query: [1_customer_segmentation.sql](/1_customer_segmentation.sql)

**Visualization:**
<img src='images/customer_segmentation.jpg'>

**Key Findings:**

- High-value segment (25% of customers) drives 66% of revenue ($135.4M)
- Mid-value segment (50% of customers) generates 32% of revenue ($66.6M)
- Low-value segment (25% of customers) accounts for 2% of revenue ($4.3M)

**Business Insights**

- High-Value (66% revenue): Offer premium membership program to 12,372 VIP customers, as losing one customer significantly impacts revenue
- Mid-Value (32% revenue): Create upgrade paths through personalized promotions, with potential $66.6M -> $135.4M revenue opportunity
- Low-Value (2% revenue): Design re-engagement campaigns and price-sensitive promotions to increase purchase frequency

### 2. Cohort Analysis

- Tracked revenue and customer count per cohorts
- Cohorts were grouped by year of first purchase
- Analyzed customer retention at a cohort level

Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)

**Visualization:**
![Cohort Analysis](/images/cohort.jpg)

**Key Findings:**

- Revenue per customer shows an alarming decreasing trend over time
  - 2022-2024 cohorts are consistently performing worse than earlier cohorts
  - NOTE: Although net revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value

**Business Insights**

- Value extracted from customers is decreasing over time and needs further investigation.
- In 2023 we saw a drop in number of customers acquired, which is concerning.
- With both lowering LTV and decreasing customer aqcuisition, the company is facing a potential revenue decline.
  {Repeat for each analysis approach}

### 3. Customer Retention

- Identified customers at risk of churning
- Analyzed last purchase patterns
- Calculated customer-specific metrics

Query: [3_retention_analysis.sql](/3_retention_analysis.sql)

**Visualization:**
<img src='images/3_customer_churn_cohort_year.jpg' alt='Customer Churn by Cohort Year'>

**Key Findings:**

- Cohort churn stabilizes at ~90% after 2-3 years,
  indicating a predictable long-term retention pattern.
- Retention rates are consistently low (8-10%) across all cohorts,suggesting retention issues are systemic rather than specific to certain years.
- Newer cohorts (2022-2023) show similar churn trajectories, signaling that without intervention, future cohorts will follow the same pattern.

**Business Insights**

- Strengthen early engagement strategies to target the first 1-2 years with onboarding incentives, loyalty rewards, and personalized offers to improve long-term retention.
- Re-engage high-value churned customers by focusing on targeted win-back campaings rather than broad retention efforts, as reactivating valuable users may yield higher ROI.
- Predict & preempt churn risk and use customer-specific warning indicators to proactively intervene with at-risk users before they lapse.

### 4. Regional Sales Performance Analysis

- Aggregated sales data by country, state, and city
- Calculated key regional metrics:

  - Total Orders

  - Total Revenue

  - Total Profit

  - Gross Margin (%)

  - Average Delivery Days

- Ranked results by total revenue to identify top-performing regions and uncover potential geographic inefficiencies

Query: [4_regional_sales_performance_analysis.sql](/4_regional_sales_performance_analysis.sql)

**Visualization:**
<img src='images/4_regional_sales_loss_countries.jpg' alt='Customer Churn by Cohort Year'>

**Key Findings:**

- Several countries show strong sales volumes but negative profitability, suggesting high operational costs or discount-heavy strategies.
- The top 10 countries by revenue are simultaneously those with the greatest profit losses, signaling potential misalignment between revenue growth and margin management.
- Certain cities within these countries drive significant revenue but also amplify losses — likely due to logistics costs or low-margin pricing structures.

**Business Insights**

- **Optimize pricing and discounting** strategies in top-revenue but loss-making countries to improve gross margins.
- **Investigate regional cost drivers** (e.g., shipping, import taxes, local promotions) that may be eroding profit margins.
- **Focus on operational efficiency** and supply chain improvements in underperforming regions rather than purely chasing revenue growth.
- **Regional benchmarking** can identify successful markets whose playbooks could be replicated in loss-heavy regions.

### 5. Demographic Sales & Profitability Analysis

- Aggregated sales data by gender, age group, and occupation
- Calculated key demographic metrics:

  - Total Orders

  - Total Revenue

  - Total Profit

  - Gross Margin (%)

- Ranked results by total profit to identify top-performing customer segments and uncover potential demographic inefficiencies

Query: [5_customer_demographic_analysis](/5_customer_demographic_analysis.sql)

**Visualization:**
<img src='images/5_customer_demographic_analysis.jpg' alt='Customer Churn by Cohort Year'>

**Key Findings:**

- All demographic segments (gender, age, and occupation) show **negative profitability**, despite strong overall sales volumes.

- **Both genders** generate similar revenue (~32M each) but share nearly identical total losses (~–12.5M), indicating that profitability issues are structural rather than gender-based.

- The 31–60 age group records the highest sales (≈29M) but also the largest total loss (≈–11M).

- Some occupations still manage to minimize losses, suggesting operational or pricing efficiencies worth further investigation.

**Business Insights**

- **Review pricing and cost structure** across all customer segments to correct negative gross margins.
- **Target operational inefficiencies** in middle-aged customer markets (31–60), as they drive most revenue but also the largest losses.
- **Analyze top occupations** by profit to identify successful sales strategies that could be scaled across other demographics.
- Consider **introducing segmented pricing** or promotions aligned with specific age and occupation groups to improve profitability.

---

## Strategic Recommendations

Based on the analysis findings, the following actions are recommended to address profitability challenges and improve customer retention:

### 1. Immediate Actions (0-3 months)

- **Fix Pricing & Cost Structure:** Conduct urgent review of pricing strategy and operational costs across all segments to address negative margins
- **Protect High-Value Customers:** Launch VIP retention program for top 25% of customers who drive 66% of revenue
- **Stop Geographic Losses:** Suspend or restructure operations in top loss-making countries until profitability model is validated

### 2. Short-Term Initiatives (3-6 months)

- **Improve Early Retention:** Implement onboarding programs and engagement campaigns targeting customers in their first 1-2 years
- **Optimize Regional Operations:** Investigate and reduce logistics costs, shipping inefficiencies, and discount strategies in underperforming regions
- **Segment-Specific Pricing:** Introduce tailored pricing and promotions for different demographic groups based on profitability potential

### 3. Long-Term Strategy (6-12 months)

- **Reverse LTV Decline:** Develop strategies to increase customer value over time, focusing on upselling and cross-selling to existing customers
- **Scale What Works:** Replicate successful strategies from profitable segments/regions to underperforming areas
- **Predictive Churn Models:** Build data-driven early warning systems to identify and intervene with at-risk customers before they churn

## Technical Details

- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQLو DBeaver, PGadmin
- **Visualization:** ChatGPT
