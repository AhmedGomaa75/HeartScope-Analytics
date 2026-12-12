::: {align="center"}
# 🫀 HeartScope

### Hospital Data Analytics & Heart Disease Insights

**An end-to-end data analytics project exploring cardiac admissions, treatment costs, clinical indicators, and patient outcomes.**

[![Google Drive](https://img.shields.io/badge/Google_Drive-Project_Files-4285F4?style=for-the-badge&logo=googledrive&logoColor=white)](https://drive.google.com/drive/folders/1wlw2soH9ea7IVM6B-qv1l-_Pk6IfiDuF?usp=sharing)

![Admissions](https://img.shields.io/badge/Admissions-51%2C000-4CC9FF?style=for-the-badge&labelColor=0B1B33)
![Hospitals](https://img.shields.io/badge/Hospitals-12-2EA7F1?style=for-the-badge&labelColor=0B1B33)
![Governorates](https://img.shields.io/badge/Governorates-10-1085E3?style=for-the-badge&labelColor=0B1B33)

![Excel](https://img.shields.io/badge/Excel-1478DC?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL_8-126BD4?style=for-the-badge)
![Tableau](https://img.shields.io/badge/Tableau-0F5ECC?style=for-the-badge)
![Power_BI](https://img.shields.io/badge/Power_BI-0D51C4?style=for-the-badge)
![Python](https://img.shields.io/badge/Python-0B44BC?style=for-the-badge)
:::

---

## 📌 Project Overview

**HeartScope** is an end-to-end data analytics project developed as part of the **Digital Egypt Pioneers Initiative (DEPI) — Junior Data Analysis Track, 2025/2026**.

The project analyzes **51,000 cardiac admissions** across **12 hospitals** and **10 governorates** over the period **2023–2025**. It applies a multi-tool analytics workflow covering data profiling, cleaning, dimensional modeling, exploratory analysis, KPI development, and interactive reporting.

The analysis is organized around three core business questions:

1. **Where does the money go?**  
   Understand how cardiac treatment costs are distributed across departments, cost tiers, and patient groups.
2. **Who carries the risk?**  
   Explore how clinical indicators differ between admissions with positive and negative cardiac diagnoses.
3. **Do spending and outcomes move together?**  
   Examine the relationship between treatment costs, in-hospital mortality, and 30-day readmissions.

> **Key Finding:** Cardiac Surgery and ICU account for **20.7% of admissions** but drive **65.0% of total treatment costs**. Meanwhile, elevated blood sugar is recorded in **71.8% of admissions**, making it the most prevalent clinical marker in the dataset.

---

## 🎯 Project Objectives

- Analyze treatment-cost distribution across departments, cost tiers, and insurance coverage groups.
- Identify key clinical markers associated with positive cardiac diagnoses.
- Evaluate in-hospital mortality and 30-day readmission patterns across departments and cost tiers.
- Build a unified star schema analytical model and reconcile reported KPIs across Excel, SQL, Tableau, and Power BI.
- Translate analytical findings into actionable operational recommendations through dashboards, a final report, and an executive presentation.

---

## 🔍 Scope of Analysis

| Analysis Area | Focus |
| :--- | :--- |
| **Cost & Resources** | Department-level costs, cost tiers, and insurance coverage groups |
| **Clinical Analysis** | Age, blood sugar, troponin, ejection fraction, and length of stay |
| **Patient Outcomes** | In-hospital mortality and 30-day readmissions |
| **Data Consistency** | Cross-tool reconciliation of key metrics across Excel, SQL, Tableau, and Power BI |

---

## 📊 Key Metrics & Findings

| Metric | Result |
| :--- | :---: |
| **Admissions analyzed** | 51,000 |
| **Raw records before cleaning** | 52,200 |
| **Hospitals** | 12 |
| **Governorates** | 10 |
| **Departments** | 5 |
| **Positive diagnosis rate** | 61.5% |
| **In-hospital mortality** | 2.7% |
| **30-day readmission rate** | 8.6% |
| **Average length of stay** | 4.96 days |
| **Total treatment cost** | EGP 1,242,448,321 |
| **Average cost per admission** | EGP 24,361 |
| **Insured patients** | 84.6% |
| **High and very-high cost admissions** | 67.7% |
| **Admissions with elevated blood sugar** | 71.8% |
| **Admissions with elevated troponin** | 32.4% |

### Treatment Cost by Department

| Department | Share of Total Cost | Average Cost per Case |
| :--- | :---: | :---: |
| **Cardiac Surgery** | 33.9% | EGP 143.8K |
| **ICU** | 31.1% | EGP 50.5K |
| **Cardiology** | 18.0% | EGP 16.0K |
| **Emergency** | 10.3% | EGP 10.1K |
| **Internal Medicine** | 6.6% | EGP 6.0K |

*Note: Percentages may not total exactly 100% due to rounding.*

---

## 💡 Strategic Recommendations

Based on the analytical findings, three operational focus areas are highlighted for hospital resource and care management:

1. **High-Cost Department Resource Optimization (Cardiac Surgery & ICU):**  
   Since **65.0%** of total expenditure is concentrated in Cardiac Surgery and ICU, hospitals should implement standardized clinical pathways, preoperative length-of-stay reviews, and targeted ICU bed-turnover monitoring to improve cost efficiency without compromising care quality.
2. **Preventive Glycemic Screening & Management:**  
   With **71.8%** of cardiac admissions presenting elevated blood sugar, integrating routine metabolic and glycemic screening protocols during early Cardiology and Emergency triage can support earlier risk stratification and reduce escalation to critical care.
3. **Post-Discharge Follow-Up for High-Risk Tiers:**  
   To address the **8.6%** 30-day readmission rate, structured post-discharge follow-up programs (within 7–14 days) should prioritize high-cost and elevated-troponin patients to minimize preventable hospital readmissions.

---

## 🧰 Tools & Technologies

| Tool | Usage |
| :--- | :--- |
| **Microsoft Excel** | Power Query, Power Pivot, DAX measures, PivotCharts, and interactive slicers |
| **MySQL 8** | Data cleaning, relational database design, star schema implementation, and KPI queries |
| **Tableau** | Multi-page interactive dashboards and visual storytelling |
| **Power BI** | Interactive executive reporting and dynamic KPI dashboards |
| **Python (pandas)** | Exploratory data analysis (EDA) and statistical validation |

---

## ⚙️ Project Workflow & Data Architecture

1. **Data Understanding & Profiling** — Audited 52,200 raw records to assess completeness, distributions, and anomalies.
2. **Data Cleaning & Preparation** — Standardized hospital names, enforced strict cost and date data types, removed duplicates and out-of-range values, yielding 51,000 clean records.
3. **Dimensional Data Modelling (Star Schema)** — Architected a star schema (**1 Fact Table + 6 Dimension Tables**) in MySQL 8 and mirrored it in Excel Power Pivot:
   ```text
                     [ Dim_Hospital ]     [ Dim_Department ]
                            \                    /
   [ Dim_Date ] --------> [ Fact_Admissions ] <-------- [ Dim_Patient ]
                            /                    \
                    [ Dim_Diagnosis ]      [ Dim_Insurance ]
