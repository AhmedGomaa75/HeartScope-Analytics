# 🫀 HeartScope — Hospital Data Analytics and Heart Disease Insights


<p align="center">

![Admissions](https://img.shields.io/badge/Admissions-51,000-4CC9FF?style=for-the-badge&labelColor=0B1B33)
![Hospitals](https://img.shields.io/badge/Hospitals-12-2EA7F1?style=for-the-badge&labelColor=0B1B33)
![Governorates](https://img.shields.io/badge/Governorates-10-1085E3?style=for-the-badge&labelColor=0B1B33)

</p>

<p align="center">

![Excel](https://img.shields.io/badge/Microsoft_Excel-1478DC?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL_8-126BD4?style=for-the-badge)
![Tableau](https://img.shields.io/badge/Tableau-0F5ECC?style=for-the-badge)
![Power BI](https://img.shields.io/badge/Power_BI-0D51C4?style=for-the-badge)
![Python](https://img.shields.io/badge/Python-0B44BC?style=for-the-badge)

</p>

## 📌 Project Name

**HeartScope — Hospital Data Analytics and Heart Disease Insights**

Repository: `HeartScope-Analytics`
Track: Junior Data Analysis — Digital Egypt Pioneers Initiative (DEPI), 2025/2026

---

## 💡 Project Idea

HeartScope is an end-to-end data analytics project built on **51,000 cardiac admissions** from **12 Egyptian hospitals** across three years (2023–2025). It follows the full DEPI Data Analytics workflow: cleaning the raw extract, modelling it in SQL, building an Excel Power Pivot model with DAX measures, and presenting the results through interactive Tableau and Power BI dashboards, a written report and a discussion deck.

The project answers three questions:

1. **Where does the money go?** Which departments and patient groups carry the cost of cardiac care.
2. **Who carries the risk?** Which clinical markers separate a positive cardiac diagnosis from a negative one.
3. **Does the spending buy better outcomes?** Whether cost, mortality and 30-day readmission move together.

**Headline finding:** Cardiac Surgery and ICU together treat 20.7% of patients but absorb 65.0% of total treatment cost, while elevated blood sugar appears in 71.8% of all admissions, the single most common clinical marker in the dataset.

> **Data note:** the dataset is a public cardiac admissions dataset taken from **Kaggle**; the original dataset name and link were not retained by the team. No patient-level rows are published here. Every published figure is an aggregate that can be recomputed from the SQL scripts.

---

## 👥 Team Members

| # | Name |
| --- | --- |
| 1 | Ahmed Gomaa |
| 2 | Bassem Taher |
| 3 | Jana Mostafa |
| 4 | Mariam Mostafa |
| 5 | Menna Roshdy |

---

## 📅 Work Plan

The project ran over five weeks.

| Week | Phase | What was done |
| --- | --- | --- |
| 1 | Data collection and profiling | Received the raw extract (52,200 rows), profiled every column, identified missing values, duplicate hospital spellings, and cost and date fields stored as text. |
| 2 | Cleaning and preparation | Built the cleaning pipeline: standardised hospital names, converted cost and dates to numeric types, applied the four cost tiers by one shared rule, and produced the 51,000-row clean table. |
| 3 | Data modelling | Designed the star schema (one fact table plus six dimensions), built it in MySQL, and rebuilt it as an Excel Power Pivot model with DAX measures. |
| 4 | Visualisation | Built the three Excel dashboard pages (Overview, Clinical and Outcomes, Cost and Resources), then published the analysis to Tableau as five interactive pages. |
| 5 | Documentation and delivery | Wrote the final report, built the discussion deck, ran reconciliation checks between Excel and SQL, and prepared the repository and the discussion. |

---

## 🧩 Roles & Responsibilities

| Name | Role | Responsibilities |
| --- | --- | --- |
| **Ahmed Gomaa** | Team Leader | Project planning and coordination, Excel data model and DAX measures, Excel dashboard, Tableau dashboards, final report and presentation. |
| **Jana Mostafa** | Data Modelling | SQL database design, star schema, cleaning and KPI queries. |
| **Bassem Taher** | Python Analysis | Exploratory analysis and statistical checks in Python. |
| **Menna Roshdy** | Business Reporting | Power BI report design and the shared reporting model. |
| **Mariam Mostafa** | Data Preparation | Data cleaning support, documentation and quality checks. |

---

## 📊 KPIs

| KPI | Value |
| --- | --- |
| Admissions analysed | 51,000 |
| Raw rows before cleaning | 52,200 |
| Hospitals / governorates / departments | 12 / 10 / 5 |
| Positive diagnosis rate | 61.5% |
| In-hospital mortality | 2.7% |
| 30-day readmission rate | 8.6% |
| Average length of stay | 4.96 days |
| Total treatment cost | EGP 1,242,448,321 |
| Average cost per admission | EGP 24,361 |
| Insured patients | 84.6% |
| High and very-high cost tiers | 67.7% of admissions |
| Elevated blood sugar | 71.8% of admissions |
| Elevated troponin | 32.4% of admissions |

**Cost concentration by department:** Cardiac Surgery 33.9%, ICU 31.1%, Cardiology 18.0%, Emergency 10.3%, Internal Medicine 6.6%.

**Average cost per case:** Cardiac Surgery EGP 143.8K, ICU EGP 50.5K, Cardiology EGP 16.0K, Emergency EGP 10.1K, Internal Medicine EGP 6.0K.

---

## 👨‍🏫 Instructor

**Prof. Amal Mahmoud**

Digital Egypt Pioneers Initiative (DEPI) — Ministry of Communications and Information Technology
Junior Data Analysis Track — 2025/2026

---

## 📄 Project Files

All project files are in one shared folder:

**[HeartScope Analytics Project — Google Drive](https://drive.google.com/drive/folders/1wlw2soH9ea7IVM6B-qv1l-_Pk6IfiDuF?usp=sharing)**

| Folder | What it contains |
| --- | --- |
| `Excel/` | Excel dashboard pages: Overview, Clinical and Outcomes, Cost and Resources |
| `Tableau/` | Five Tableau dashboard pages |
| `Power-BI/` | Power BI report pages |
| `SQL/` | Cleaning script, star schema and KPI queries |
| `Documentation/` | Final project report (PDF) and the discussion deck (PPTX) |

> **On the workbook.** The live Excel workbook holds the 51,000-row source table, so it is not shared at this link. It is available directly from the project team on request. Everything in this folder is aggregate output: no patient-level rows appear in the report, the deck, the screenshots or the SQL scripts.

---

## 📂 Dataset

| Item | Detail |
| --- | --- |
| Subject | Cardiac admissions, 12 Egyptian hospitals across 10 governorates |
| Period | 2023–2025 |
| Raw rows | 52,200 |
| Clean rows | 51,000 |
| Grain | One row per admission |
| Source | Kaggle (public cardiac admissions dataset) |
| Access | Not published here. The source extract holds patient-level rows, so only aggregates and scripts are shared. |

---

## 🎯 Project Objectives

- Quantify where cardiac treatment cost concentrates across departments and patient groups.
- Identify the clinical markers that separate a positive cardiac diagnosis from a negative one.
- Test whether higher spending is associated with better outcomes, using mortality and 30-day readmission.
- Build one consistent model that serves Excel, Tableau and Power BI without the numbers drifting between tools.

---

## 🔍 Project Scope

1. **Cost drivers:** which departments, cost tiers and insurance groups carry the spend.
2. **Clinical risk:** how age, blood sugar, troponin, ejection fraction and stay length move with a positive diagnosis.
3. **Outcomes:** how mortality and 30-day readmission distribute across departments and cost tiers.
4. **Consistency:** the same KPIs, computed the same way, across Excel, SQL, Tableau and Power BI.

---

## 🛠️ Tools & Technologies

- **Microsoft Excel** — Power Query, Power Pivot, DAX, PivotCharts, slicers
- **MySQL 8** — cleaning, star schema, KPI queries
- **Tableau** — five interactive dashboard pages
- **Power BI** — reporting layer
- **Python (pandas)** — exploratory analysis and statistical checks

---

## ⚙️ Project Workflow

1. **Data understanding:** profiling 52,200 raw rows and every column.
2. **Data cleaning:** standardising hospital names, fixing cost and date types, removing duplicates and out-of-range values.
3. **Data preparation:** applying the four cost tiers by one shared rule and producing the 51,000-row clean table.
4. **Data modelling:** one fact table plus six dimensions, built in MySQL and mirrored as an Excel Power Pivot model.
5. **Exploratory analysis:** distributions, correlations and the clinical markers behind a positive diagnosis.
6. **Data visualisation:** three Excel dashboard pages and five Tableau pages, built on the same measures.
7. **Insights and delivery:** the final report, the discussion deck, and the reconciliation between every tool.

---

## 📁 Project Structure

```text
HeartScope Analytics Project/
│
├── Excel/            Excel dashboard pages
├── Tableau/          Tableau dashboard pages
├── Power-BI/         Power BI report pages
├── SQL/              Cleaning, star schema and KPI queries
├── Documentation/    Final report and discussion deck
│
└── README.md
```

---

## ⚠️ Limitations

The dataset is a public Kaggle extract whose original dataset name and link were not retained by the team, so the figures describe this file rather than a verified patient population and no clinical or causal conclusion is drawn anywhere in this project. Cost figures are nominal EGP with no inflation adjustment. The results describe these 12 hospitals, not Egyptian cardiac care as a whole.

## ⚖️ Disclaimer

Educational project. Not medical advice.
