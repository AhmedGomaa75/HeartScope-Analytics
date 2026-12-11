# HeartScope — Cardiac Care Analytics Across 12 Egyptian Hospitals

## 1. Project Name

**HeartScope — Hospital Data Analytics and Heart Disease Insights**

Repository: `HeartScope-Analytics`

---

## 2. Project Idea

HeartScope is an end-to-end data analytics project built on **51,000 cardiac admissions** from **12 Egyptian hospitals** across three years (2023–2025). The project follows the full DEPI Data Analytics workflow: cleaning the raw extract, modelling it in SQL, building an Excel Power Pivot model with DAX measures, and presenting it through interactive Tableau dashboards, a written report and a discussion deck.

The project answers three questions:

1. **Where does the money go?** Which departments and patient groups carry the cost of cardiac care.
2. **Who carries the risk?** Which clinical markers separate a positive cardiac diagnosis from a negative one.
3. **Does the spending buy better outcomes?** Whether cost, mortality and 30-day readmission move together.

**Headline finding:** Cardiac Surgery and ICU together treat 20.7% of patients but absorb 65.0% of total treatment cost, while elevated blood sugar appears in 71.8% of all admissions, the single most common clinical marker in the dataset.

> **Data note:** the dataset is simulated training data and its provenance is not confirmed. No patient-level rows are published in this repository. Every published figure is an aggregate that can be recomputed from the SQL scripts.

---

## 3. Team Members

| # | Name |
| --- | --- |
| 1 | Ahmed Gomaa |
| 2 | Bassem Taher |
| 3 | Jana Mostafa |
| 4 | Mariam Mostafa |
| 5 | Menna Roshdy |

**Track:** Junior Data Analysis — Digital Egypt Pioneers Initiative (DEPI)
**Academic Year:** 2025/2026

---

## 4. Work Plan

The project ran over five weeks.

| Week | Phase | What was done |
| --- | --- | --- |
| 1 | Data collection and profiling | Received the raw extract (52,200 rows), profiled every column, identified missing values, duplicate hospital spellings, and cost and date fields stored as text. |
| 2 | Cleaning and preparation | Built the cleaning pipeline: standardised hospital names, converted cost and dates to numeric types, applied the four cost tiers by one shared rule, and produced the 51,000-row clean table. |
| 3 | Data modelling | Designed the star schema (one fact table plus six dimensions), built it in MySQL, and rebuilt it as an Excel Power Pivot model with DAX measures. |
| 4 | Visualisation | Built the three Excel dashboard pages (Overview, Clinical and Outcomes, Cost and Resources), then published the analysis to Tableau as five interactive pages. |
| 5 | Documentation and delivery | Wrote the final report, built the discussion deck, ran reconciliation checks between Excel and SQL, and prepared the repository and the discussion. |

---

## 5. Roles & Responsibilities

| Name | Role | Responsibilities |
| --- | --- | --- |
| Ahmed Gomaa | Team Leader | Project planning and coordination, Excel data model and DAX measures, Excel dashboard, Tableau dashboards, final report and presentation. |
| Jana Mostafa | Data Modelling | SQL database design, star schema, cleaning and KPI queries. |
| Bassem Taher | Python Analysis | Exploratory analysis and statistical checks in Python. |
| Menna Roshdy | Business Reporting | Power BI report design and the shared reporting model. |
| Mariam Mostafa | Data Preparation | Data cleaning support, documentation and quality checks. |

---

## 6. KPIs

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

**Cost concentration:** Cardiac Surgery 33.9%, ICU 31.1%, Cardiology 18.0%, Emergency 10.3%, Internal Medicine 6.6%.

**Average cost per case:** Cardiac Surgery EGP 143.8K, ICU EGP 50.5K, Cardiology EGP 16.0K, Emergency EGP 10.1K, Internal Medicine EGP 6.0K.

---

## 7. Instructor

**Prof. Amal Mahmoud**

Digital Egypt Pioneers Initiative (DEPI) — Ministry of Communications and Information Technology
Junior Data Analysis Track — 2025/2026

---

## 8. Project Files

All project files are available in the shared folder:

**Google Drive:** `[ PASTE YOUR GOOGLE DRIVE LINK HERE ]`

| File | What it contains |
| --- | --- |
| `HeartScope_Final_Report.pdf` | Full final project report, 45 pages |
| `HeartScope_Final_Report.docx` | Editable version of the report |
| `HeartScope_Presentation.pptx` | Discussion deck, 29 slides |
| `01_data_cleaning.sql` | Cleaning script: raw extract to the 51,000-row clean table |
| `02_star_schema.sql` | Star schema: fact table and six dimensions |
| `03_kpi_queries.sql` | Every KPI in this README, as a query |
| `DB1_Overview.jpg` | Excel dashboard, Overview page |
| `DB2_Clinical_Outcomes.jpg` | Excel dashboard, Clinical and Outcomes page |
| `DB3_Cost_Resources.jpg` | Excel dashboard, Cost and Resources page |
| `Data_Dictionary.md` | Every column, its type and its meaning |

> **On the workbook.** The live Excel workbook holds the 51,000-row source table, so it is not published at this link. It is available directly from the project team on request. Everything in this folder is aggregate output: no patient-level rows appear in the report, the deck, the screenshots or the SQL scripts.

**Tools used:** Microsoft Excel (Power Query, Power Pivot, DAX, PivotCharts, slicers), MySQL 8, Tableau, Power BI, Python (pandas).

---

## Limitations

The dataset is simulated and its provenance is not confirmed, so no clinical or causal conclusion is drawn anywhere in this project. Cost figures are nominal EGP with no inflation adjustment. The results describe these 12 hospitals, not Egyptian cardiac care as a whole.

## Disclaimer

Educational project. Not medical advice.
