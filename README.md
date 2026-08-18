# Hospital Readmission & Cost Driver Analysis

Diagnostic analysis of 99K+ hospital encounters to identify which patient
segments drive 30-day readmissions, with a quantified cost-saving
recommendation.

## Business Question
Which patient segments and hospital factors drive 30-day readmissions and
cost, and where should a hospital intervene first?

## Dashboard
![Dashboard](dashboard/dashboard_screenshot.png)

## Key Findings
- Ages 70-90 account for 45% of all 30-day readmissions, both brackets
  above the hospital-wide benchmark rate
- Emergency admissions drive 55% of all 30-day readmissions
- Readmission rate nearly doubles with longer hospital stays (8.39% to ~15%)
- Same pattern holds for medication count (7.61% to 13.18%)
- **Estimated $4.75M savings opportunity** by improving outcomes for the
  70-90 age group alone

Full findings and methodology: [insights.md](insights.md)

## Tools & Approach
- SQL (SQLite) for data cleaning and segment analysis — see
  [sql/analysis_queries.sql](sql/analysis_queries.sql)
- Power BI for dashboarding
- Dataset: [Diabetes 130-US Hospitals (UCI/Kaggle)](https://www.kaggle.com/datasets/brandao/diabetes),
  101,766 encounters, 1999-2008

## Repo Structure
healthcare-readmission-analysis/
  README.md
  insights.md
  data_cleaning_notes.md
  analysis_notes.md
  sql/analysis_queries.sql
  dashboard/healthcare_readmission_dashboard.pbix
  dashboard/dashboard_screenshot.png