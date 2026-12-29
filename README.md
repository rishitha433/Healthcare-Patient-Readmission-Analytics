# Healthcare Patient Readmission & Hospital Resource Analytics

## 📌 Project Overview

An end-to-end Healthcare Analytics project analysing **101,766 hospital encounter records** across **71,518 unique patients** from 1999–2008, using the Diabetes 130-US Hospitals dataset.

The project explores patient demographics, 30-day hospital readmission patterns, clinical factors, medication changes, repeat patient visits and hospital length of stay.

The objective is to transform healthcare data into meaningful analytical insights that can support data-driven healthcare planning and patient care management.

---

## 🛠️ Tech Stack & Workflow

**Project Pipeline:**

`Python (Pandas, NumPy)` → `MySQL` → `Power BI` → `GitHub`

| Technology | Purpose |
|---|---|
| Python | Data preprocessing and analysis |
| Pandas & NumPy | Data cleaning, manipulation and feature engineering |
| MySQL Workbench | Database management and SQL-based business analysis |
| Microsoft Power BI | Interactive dashboards, visualizations and DAX measures |
| GitHub | Project documentation and version control |

### Python – Data Processing & Feature Engineering
- Data cleaning and preprocessing.
- Handling missing values represented by `?`.
- Engineering longitudinal patient visit counters such as `patient_visit_num` and `total_patient_visits`.
- Creating clinical risk categories: Low, Moderate and High.

### MySQL – Business Analysis
- Relational data querying and analytical aggregations.
- Analysing readmission patterns across patient demographics and clinical dimensions.
- Exploring readmission rates by age, admission type, discharge disposition, medication changes and risk tier.

### Power BI – Interactive Visualization
- Developed a four-page interactive healthcare dashboard.
- Created KPI measures using DAX.
- Designed visualizations for patient demographics, readmission patterns and hospital utilization.
- Implemented an Age Group slicer with controlled visual interactions.

---

## 📊 Key Project Metrics

| Metric | Value |
|---|---:|
| Total Hospital Encounters | 101,766 |
| Unique Patients | 71,518 |
| 30-Day Readmissions | 11,357 |
| 30-Day Readmission Rate | 11.16% |
| Average Length of Stay | 4.40 days |
| Length of Stay Range | 1–14 days |

*The readmission rate is calculated using 11,357 encounters labelled `<30` divided by 101,766 total encounters.*

---

## 🖥️ Power BI Dashboard Architecture & Previews

The dashboard consists of four pages designed to provide an overview of patient demographics, clinical factors, readmission patterns and hospital utilization.

### 1. Executive Overview

Provides a high-level summary of healthcare encounter data through KPI cards and visualizations.

![Executive Overview](05_GitHub_Documentation/Dashboard%20Page%20-%201.png)

### 2. Patient Demographics & Visit Patterns

Explores patient demographics, gender distribution and repeat patient visit categories.

Visit categories include:
- 1 Visit
- 2 Visits
- 3–5 Visits
- More than 5 Visits

![Patient Demographics](05_GitHub_Documentation/Dashboard%20Page%20-%202.png)

### 3. Readmission Intelligence & Clinical Factors

Examines readmission-related patterns across:
- Admission Type
- Medication Changes (`Ch` vs. `No`)
- Discharge Disposition

![Readmission Intelligence](05_GitHub_Documentation/Dasboard%20Page%20-%203.png)

### 4. Hospital Utilization & Readmission Risk

Explores hospital utilization and readmission risk through:
- Readmission Rate by Risk Tier.
- Average Hospital Stay by Readmission Status.
- Age Group dropdown slicer.
- Interactive healthcare metrics table.

The Age Group slicer filters the metrics table while the two charts remain unaffected.

![Hospital Utilization](05_GitHub_Documentation/Dashboard%20Page%20-%204.png)

---

## 💡 Business Applications

The analysis provides a framework for healthcare teams to:

- Monitor hospital readmission patterns.
- Understand patient demographics and repeat visit behaviour.
- Explore clinical and admission-related patterns associated with readmissions.
- Compare hospital stay durations across readmission groups.
- Examine patient risk categories and healthcare utilization metrics.

These analyses can help support further investigation into patient care management and hospital resource planning.

---

## 📂 Repository Structure

```text
Healthcare-Patient-Readmission-Analytics/
│
├── 02_Python/
│   └── 01_Healthcare_Data_Cleaning.ipynb
│
├── 03_SQL/
│   └── 02_Healthcare_Business_Analysis.sql
│
├── 04_PowerBI/
│   └── Healthcare_Patient_Readmission_Analytics.pbix
│
├── 05_GitHub_Documentation/
│   ├── Dashboard Page - 1.png
│   ├── Dashboard Page - 2.png
│   ├── Dasboard Page - 3.png
│   └── Dashboard Page - 4.png
│
└── README.md
```

---

## 🚀 How to Run This Project

### Step 1: Download the Dataset

Download the Diabetes 130-US Hospitals dataset from the [UCI Machine Learning Repository](https://uci.edu).

### Step 2: Python Preprocessing

- Open `02_Python/01_Healthcare_Data_Cleaning.ipynb`.
- Run the notebook to perform the documented preprocessing and feature engineering steps.
- Generate the processed dataset for subsequent analysis.

### Step 3: MySQL Analysis

- Import the processed dataset into MySQL Workbench.
- Open `03_SQL/02_Healthcare_Business_Analysis.sql`.
- Execute the SQL queries to reproduce the analytical aggregations.

### Step 4: Power BI Dashboard

- Open `04_PowerBI/Healthcare_Patient_Readmission_Analytics.pbix` using Power BI Desktop.
- Configure the data source if required.
- Explore the four interactive dashboard pages.

---

## 🎯 Project Outcome

This project demonstrates an end-to-end healthcare analytics workflow combining data preprocessing, SQL-based analysis and interactive business intelligence reporting.

It showcases practical applications of Python, Pandas, NumPy, MySQL and Power BI in analysing real-world healthcare data.

---

## 📚 Dataset Citation

Clore, J., Cios, K., DeShazo, J., & Strack, B. (2014). *Diabetes 130-US Hospitals for Years 1999–2008* [Dataset]. UCI Machine Learning Repository. https://doi.org.
