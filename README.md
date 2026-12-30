# IKEA Gifting Customer Analytics

*A data analytics portfolio project using MS-Excel, SQL, Python and Power BI*

**Author:** **Ankit Dutta**

> Independent portfolio project, not affiliated with or endorsed by IKEA. "IKEA Gifting" is a fictional business name applied to public data from a UK online gift retailer. The figures do not describe IKEA's performance.

![Home](screenshots/Home-Dashboard.png)

## Project Overview

This project analyses two years of online retail transactions to understand customer value and churn. SQL cleans the data, Python groups customers using RFM (Recency, Frequency, Monetary) analysis, and a Power BI dashboard presents the results.

## Business Problem

Without knowing which customers bring the most revenue or which are slipping away, marketing treats everyone the same. The aim is to find who to reward, who to win back and where to spend less.

## Business Questions

- Who are the most valuable customers, and how much revenue do they contribute?
- Which customers are at risk of churning?
- How do revenue and customer numbers change over time?
- How do value and churn differ by country?
- What action suits each customer segment?

## Key Findings

- **Customers:** 5,881 identified customers, with about £17M in revenue.
- **Champions:** about 22% of customers bring about 68% of revenue.
- **At Risk:** 821 customers hold about £1.6M of past revenue.
- **Churn:** 50.86% of customers had no purchase in the last 90 days of the data.
- **Market:** the United Kingdom is by far the largest.

## Recommended Actions

| Segment | Action |
|---|---|
| Champions | Reward with early access and loyalty perks |
| Loyal | Cross-sell and offer volume deals |
| At Risk | Prioritise personalised win-back campaigns |
| Needs Attention | Send reminders and limited-time offers |
| New | Encourage a second purchase |
| Lost | Use low-cost reactivation emails |

## Data

- **Source:** [Online Retail II, UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
- **Citation:** Chen, D. (2012), https://doi.org/10.24432/C5CG6D, licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- **Size:** 1,067,371 rows, December 2009 to December 2011
- **Main fields:** invoice, product, quantity, date, price, customer ID and country

**Original raw Data files are not included in this repository. It can be downloaded from the link above.**

## Tools

| Tool | Used for |
|---|---|
| SQL Server | Combining, cleaning and deduplicating data |
| Python (pandas) | RFM scoring, segmentation and churn flag |
| Power BI | Interactive dashboard |

## Project Workflow

1. **Requirements:** documented objectives and questions in a [BRD](IKEA%20Gifting%20BRD.pdf).
2. **SQL:** combined both years and removed duplicates (1,067,371 to 1,033,036 rows).
3. **Python:** scored each customer on RFM and flagged churn.
4. **Power BI:** built the dashboard with slicers and page navigation.

## Dashboard

### Revenue Overview
![Revenue overview](screenshots/RevenueOverview-Dashboard.png)

### Customer Overview
![Customer overview](screenshots/CustomerOverview-Dashboard.png)

### RFM by Segment
![RFM by segment](screenshots/SegmentRFM-Dashboard.png)

### RFM by Country
![RFM by country](screenshots/CountryRFM-Dashboard.png)

## Repository Structure

```
Cleaned data/        RetailCleaned.zip
RFM segmented data/  EcommerceDashboardData1.xlsx
sql/                 ikea_queries.sql
python/              rfm_segmentation.ipynb
powerBI/             ikea_dashboard.pbix
dashboard as PDF/    ikea_dashboard.pdf
screenshots/         dashboard images
                     IKEA Gifting BRD.pdf
                     README.md
```

## How to Reproduce

1. Import both sheets of the UCI Excel file into SQL Server.
2. Run `sql/ikea_queries.sql`.
3. Export the `RetailCleaned` table as `RetailCleaned1.csv`, without headers, into `python/`.
4. Run `python/rfm_segmentation.ipynb`.
5. Open `powerBI/ikea_dashboard.pbix` and point it to the new Excel output.

## Limitations

- Cancelled orders are not netted off, so revenue may be overstated.
- Rows without a customer ID are excluded from customer analysis.
- The 90-day churn rule is a fixed assumption.
- 2009 and 2011 are not full calendar years.
