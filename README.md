# Online Retail Analysis | Python, SQL & Power BI

## About the Project

This is an end-to-end data analysis project based on an online retail dataset covering December 2009 to December 2011.

The main aim of this project was to understand the business's sales performance, identify top-performing products and countries, and analyse customer purchasing behaviour.

I used Python for data cleaning, MySQL for SQL analysis and Power BI to create interactive dashboards.

## Tools Used

- **Python:** Data cleaning and preparation using Pandas.
- **MySQL:** Writing SQL queries to analyse sales and customer data.
- **Power BI:** Creating dashboards to understand business performance.

## Business Questions

During this project, I tried to answer the following questions:

- How much revenue did the business generate?
- Which countries and products performed best?
- What are the monthly sales trends?
- How many customers made repeat purchases?
- Who are the most valuable customers?
- How much sales value was lost due to cancellations?

## Key Findings

Here are some of the important findings from my analysis:

| Metric | Result |
|---|---:|
| Total Revenue | £18.93M |
| Total Orders | 39,516 |
| Identified Customers | 5,852 |
| Average Order Value | £478.95 |

- **Country Performance:** The United Kingdom generated the highest revenue, approximately £16.2M.
- **Monthly Sales:** November recorded the highest sales activity.
- **Customer Analysis:** Around 23% of customers contributed approximately 69% of the revenue from identified customers.
- **Repeat Customers:** Approximately 72% of identified customers made more than one purchase.

## Power BI Dashboards

I created three dashboards to present the analysis in a simple and understandable way.

### 1. Executive Overview

<img width="1324" height="747" alt="executive_overview" src="https://github.com/user-attachments/assets/70f7a07e-c536-47a4-8852-06aee396b80e" />


This dashboard provides an overall view of sales performance, revenue, orders and monthly trends.

### 2. Product & Return Analysis

<img width="1326" height="748" alt="product" src="https://github.com/user-attachments/assets/4e188905-e2c1-43a5-ab44-f775bb3f49c8" />



This dashboard focuses on product performance and cancelled transactions.

### 3. Customer & RFM Analysis

<img width="1326" height="748" alt="customer" src="https://github.com/user-attachments/assets/1dfceb62-614c-4824-bc5d-b46e46e91a25" />



This dashboard helps understand customer purchasing behaviour and identify different customer segments using RFM analysis.

## Business Recommendations

Based on the findings, I came up with a few suggestions:

- Offer special discounts and rewards to regular and high-value customers.
- Focus on customers who have not purchased recently to improve customer retention.
- Prepare inventory in advance for busy months, especially September to November.
- Monitor cancelled orders to understand the reasons behind cancellations and reduce potential revenue loss.

## Project Structure

```text
online_retail_analysis/
│
├── python/       # Python data cleaning
├── sql/          # SQL queries and analysis
├── dashboard/    # Power BI dashboards
│
└── README.md
```

## Dataset

The dataset used in this project is the [Online Retail II Dataset](https://archive.ics.uci.edu/dataset/502/online+retail+ii).

It contains online retail transaction records from December 2009 to December 2011.

## Notes

- The dataset covers two years, but December 2011 contains incomplete data.
- Customer analysis was performed only for transactions with an available Customer ID.
- Customer-level revenue does not subtract cancelled transactions, so it may differ from the overall revenue figure.
- Cancellation value rate refers to the value of cancelled transactions, not necessarily physical product returns.

## About Me

**Abdul Wajid**

Economics Graduate | Aspiring Data Analyst

I'm interested in Data Analytics, Business Analytics and understanding business performance through data.

**Connect with me:**
- [GitHub](https://github.com/abwajid17)
- [LinkedIn](https://www.linkedin.com/in/abwajid17/)
