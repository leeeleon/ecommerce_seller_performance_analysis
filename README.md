# 🏪 Olist Marketplace - Seller Performance Analysis

---

## 🧭 Introduction

This project analyses **seller performance health** in Olist, an online e-commerce marketplace, across a 2-year period.
Sellers are evaluated across six key KPIs, and grouped into performance tiers (Low / Medium / High).  

Subsequent analyses links **delivery timeliness and logistics factors** to **average review scores**, revealing that customer satisfaction is primarily driven by **delivery punctuality and service consistency**.

Through SQL-based KPI modeling, Python correlation analysis, and data visualisation, this study identifies actionable operational levers that can improve both seller reliability and customer sentiment.

---

## 📘 Project Objectives

1. Evaluate marketplace seller performance using monthly and overall KPIs.
2. Identify the most frequently missed KPIs preventing sellers from reaching top-tier status. 
3. Quantify the relationship between delivery metrics and customer satisfaction (review scores).
4. Investigate how product attributes and timing factors influence reviews.
5. Recommend operational actions to improve seller consistency and customer experience.
   
---

## ⚙️ Tools Used

| Tool | Purpose |
|------|----------|
| **PostgreSQL + SQLAlchemy** | Data modeling, KPI view creation (`vw_monthly_seller_kpi_tier`, `vw_overall_seller_kpi_tier`) |
| **Python (pandas, seaborn, matplotlib)** | Exploratory data analysis, visualisation, hypothesis testing |
| **dotenv (.env)** | Database credentials |
| **Jupyter Notebook** | Interactive dashboarding & storytelling |

---

## 📂 Repository Structure

```text
ecommerce_seller_performance_analysis/
├── marketplace_seller_performance_analysis.ipynb # main analysis
├── README.md
├── requirements.txt
├── .gitignore
├── data/
│ ├── raw/ # source data (from Kaggle)
│ └── processed/ # cleaned data
├── scripts/
│ ├── createdb.sql
│ └── replace_translation.sql # product_category data translation
├── env/
│ └── .env # database credentials (ignored)
├── outputs/
└── docs/
  └── ERD.png # entity relationship diagram
