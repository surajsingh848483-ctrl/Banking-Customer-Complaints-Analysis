# Banking Customer Complaints & Service Quality Analysis

An end-to-end data analytics project analysing consumer complaints across banking and financial products using **Python, MySQL and Power BI**.

## Project Overview

The objective of this project is to analyse customer complaints, identify common banking service issues, evaluate company response patterns and understand complaint trends across different financial products.

The analysis helps identify areas where financial institutions can improve customer service and complaint-handling processes.

## Power BI Dashboard

![Banking Complaints Dashboard](dashboard_screenshot.png)

## Business Objectives

- Analyse complaint volumes across financial products.
- Identify the most common customer complaint issues.
- Examine monthly complaint trends.
- Compare complaint volumes across companies and states.
- Evaluate timely and untimely company responses.
- Analyse complaint submission channels.
- Build an interactive Power BI dashboard to communicate insights.

## Dataset

**Source:** [Consumer Financial Protection Bureau (CFPB)](https://www.consumerfinance.gov/data-research/consumer-complaints/)

**Products analysed:**
- Credit card
- Money transfer, virtual currency or money service
- Checking or savings account

**Analysis period:** January–December 2025.

The data was downloaded separately for each product, combined and prepared for analysis.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas, NumPy | Data manipulation and preparation |
| MySQL | SQL-based business analysis |
| Power BI | Interactive dashboard and KPI reporting |
| Jupyter Notebook | Python development and documentation |
| GitHub | Project version control and portfolio hosting |

## Project Workflow

1. **Data Collection:** Downloaded complaint data from the CFPB database.
2. **Data Cleaning:** Combined datasets, handled missing values, checked duplicates and converted date columns using Python.
3. **Exploratory Data Analysis:** Examined complaint distributions, trends, companies and response patterns.
4. **SQL Analysis:** Used aggregation, filtering, CASE statements, subqueries, CTEs and window functions to answer business questions.
5. **Power BI Dashboard:** Created KPI cards and visualisations to communicate key findings.

## Key Dashboard Metrics

- Total complaints: 258,541
- Timely complaints: 256,564
- Untimely complaints: 1,977
- Timely response rate: 99.24%
- Average response date difference: 1.24 days

*These are dashboard figures. The final published dataset and SQL results should be reconciled before treating them as definitive.*

## Key Insights

- Credit card complaints represent the largest product category.
- Web is the dominant complaint submission channel.
- A small number of companies account for a substantial share of recorded complaints.
- Complaint volumes vary across months, with January showing an unusually high volume.
- Most recorded company responses are marked timely in the CFPB dataset.
- High complaint volume does not necessarily indicate poor service; customer or transaction volume would be needed for a fair comparison.

## Business Recommendations

- Investigate recurring issues related to account management and transactions.
- Review complaint-handling processes for companies with higher untimely response counts.
- Improve digital customer support and complaint-resolution processes.
- Monitor monthly complaint trends to identify unusual increases.
- Track complaint rates alongside customer volumes for fairer company comparisons.

## Repository Structure

```text
Banking-Customer-Complaints-Analysis/
│
├── Notebook/
│   └── 01_Banking_Data_Exploration.ipynb
│
├── powerbi/
│   └── banking.pbix
│
├── sql/
│   └── Banking_analysis.sql
│
├── .gitattributes
└── README.md
```

## Limitations

- Complaint counts represent submitted complaints, not the total number of dissatisfied customers.
- Timely response is a CFPB dataset indicator and does not measure customer satisfaction.
- Response date difference is not the same as complaint resolution time.
- Company comparisons are based on complaint counts, not market share or customer volume.

## Skills Demonstrated

Python | SQL | Data Cleaning | Exploratory Data Analysis | MySQL | Power BI | Data Visualisation | Business Analysis

---

**Author:** Suraj Singh

**Project:** Banking Customer Complaints & Service Quality Analysis
