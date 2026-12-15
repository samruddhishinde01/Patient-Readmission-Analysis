# Patient Readmission Analysis

An end-to-end healthcare data analytics project focused on identifying 30-day patient readmission patterns and understanding factors associated with hospital readmissions.

## Project Overview

This project analyzes patient readmission data from 1999–2008 to understand how patient demographics, previous hospital admissions, payer codes, and discharge types relate to 30-day readmission rates.

The analysis uses Python, MySQL, and Power BI to explore healthcare data, identify important patterns, and generate insights that can support better patient follow-up and discharge planning.

## Business Problem

**Understanding the factors associated with patient readmissions within 30 days.**

The objective was to analyze patient and hospital admission data, identify readmission patterns across different categories, and provide practical recommendations to support better healthcare decisions.

## Tools & Technologies

- **Excel** – Initial dataset handling and preparation
- **Python** – Data cleaning, transformation, and analysis using Pandas and NumPy
- **Matplotlib** – Data visualization
- **MySQL** – Data storage, querying, and answering business questions
- **Power BI** – Interactive dashboards and business insights

## Data Source

The project uses the Diabetes 130-US Hospitals for Years 1999–2008 dataset from Kaggle.

- **Total Records:** 101,766
- **Total Columns:** 50
- **Unique Patients:** 71,518

The dataset contains patient demographics, admission details, diagnoses, medications, payer codes, and readmission information.

## Analysis Highlights

- Analyzed patient demographics and 30-day readmission patterns.
- Evaluated readmission rates across different age groups.
- Examined the relationship between previous inpatient admissions and readmissions.
- Compared readmission patterns across payer codes.
- Analyzed readmission rates and encounter counts by discharge type.
- Performed 20 SQL business queries across five analytical categories.
- Developed interactive Power BI dashboards to present key findings.

## Key Business Findings

| **Metric / Finding** | **Result** |
| ------------------------------------- | ------------------------------ |
| Total Encounters | 101,766 |
| Unique Patients | 71,518 |
| Total 30-Day Readmissions | 11,357 |
| Overall Readmission Rate | 11.16% |
| Highest Age-Group Readmission Rate | 20–30 Age Group – 14.24% |
| Highest Previous Admission Group Rate | 3+ Previous Admissions – 25.66% |
| Lowest Previous Admission Group Rate | 0 Previous Admissions – 8.44% |
| Highest Readmission Rate by Discharge Type* | Transfer – 21.02% |
| Highest Encounters by Discharge Type | Home – 73,244 |

*Discharge comparison excludes expired patients and discharge groups with fewer than 100 encounters.

## Recommendations

- Strengthen follow-up care for patients with multiple previous admissions.
- Improve post-discharge coordination for patients transferred to other facilities.
- Monitor patient groups showing higher readmission rates.
- Provide clear medication and care instructions before discharge.
- Focus on timely follow-up to support continuity of patient care.

## Power BI Dashboard

The Power BI report contains three pages:

1. **Readmission Overview** – Total encounters, readmissions, overall readmission rate, and patient readmission patterns.
2. **Patient Risk Analysis** – Previous admission patterns, payer-code analysis, and readmission comparisons.
3. **Discharge Analysis** – Discharge types, encounter counts, readmissions, and discharge-wise readmission rates.

### Page 1 – Readmission Overview

[Readmission Overview Dashboard](Dashboard_Screenshot/Readmission_Overview.png)

### Page 2 – Patient Risk Analysis

[Patient Risk Analysis Dashboard](Dashboard_Screenshot/Patient_Risk_Analysis.png)

### Page 3 – Discharge Analysis

[Discharge Analysis Dashboard](Dashboard_Screenshot/Discharge_Analysis.png)

## Conclusion

This project demonstrates an end-to-end healthcare data analytics workflow, from data preparation and exploratory analysis to SQL querying and interactive Power BI dashboard development.

The findings highlight readmission patterns associated with age groups, previous hospital admissions, payer codes, and discharge types. These insights can help healthcare organisations understand readmission trends and identify opportunities to improve patient follow-up and discharge care.
