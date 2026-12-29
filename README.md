Healthcare Patient Readmission & Hospital Resource Analytics


📌 Project Overview

An end-to-end Healthcare Analytics project analysing 101,766 hospital encounter records across 71,518 unique patients from 1999–2008, using the Diabetes 130-US Hospitals dataset.
The project explores patient demographics, 30-day hospital readmission patterns, clinical factors, medication changes, repeat patient visits and hospital length of stay.
The objective is to transform healthcare data into meaningful analytical insights that can support data-driven healthcare planning and patient care management.

🛠️ Tech Stack & Workflow

Project Pipeline:
Python (Pandas, NumPy) → MySQL → Power BI → GitHub

Technology	Purpose
Python
	Data preprocessing and analysis
Pandas & NumPy
	Data cleaning, manipulation and feature engineering
MySQL Workbench
	Database management and SQL-based business analysis
Microsoft Power BI
	Interactive dashboards, visualizations and DAX measures
GitHub
	Project documentation and version control

🛠️ Tech Stack & WorkflowExport to Sheets

Python – Data Processing & Feature Engineering

• Data cleaning and preprocessing.
• Handling missing values represented by ?.
• Engineering longitudinal patient visit counters such as patient_visit_num and total_patient_visits.
• Creating clinical risk categories: Low, Moderate and High.

MySQL – Business Analysis

• Relational data querying and analytical aggregations.
• Analysing readmission patterns across patient demographics and clinical dimensions.
• Exploring readmission rates by age, admission type, discharge disposition, medication changes and risk tier.

Power BI – Interactive Visualization

• Developed a four-page interactive healthcare dashboard.
• Created KPI measures using DAX.
• Designed visualizations for patient demographics, readmission patterns and hospital utilization.
• Implemented an Age Group slicer with controlled visual interactions.

📊 Key Project Metrics


Metric	Value
Total Hospital Encounters
	101,766
Unique Patients
	71,518
30-Day Readmissions
	11,357
30-Day Readmission Rate
	11.16%
Average Length of Stay
	4.40 days
Length of Stay Range
	1–14 days

📊 Key Project MetricsExport to Sheets
The readmission rate is calculated using 11,357 encounters labelled <30 divided by 101,766 total encounters.

🖥️ Power BI Dashboard Architecture & Previews

The dashboard consists of four pages designed to provide an overview of patient demographics, clinical factors, readmission patterns and hospital utilization.

1. Executive Overview

Provides a high-level summary of healthcare encounter data through KPI cards and visualizations.

2. Patient Demographics & Visit Patterns

Visit categories include:
• 1 Visit
• 2 Visits
• 3–5 Visits
• More than 5 Visits

3. Readmission Intelligence & Clinical Factors
