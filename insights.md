# Hospital Readmission & Cost Driver Analysis

## Executive Summary
Analyzed 99,353 hospital encounters (from a 10-year, 130-hospital diabetic
patient dataset) to identify which segments drive 30-day readmissions.
Patients aged 70-90 and Emergency-admitted patients disproportionately
drive readmissions, compounded by longer stays and higher medication
counts. Estimated $4.75M in potential savings by bringing the 70-90 age
group's readmission rate down to the hospital-wide benchmark.

## Business Question
Which patient segments and hospital factors drive 30-day readmissions and
cost, and where should a hospital intervene first?

## Dataset & Methodology
- Source: Diabetes 130-US Hospitals dataset (UCI/Kaggle), 101,766 raw
  encounters, 1999-2008.
- Tools: SQL (SQLite) for cleaning/analysis, Power BI for dashboarding.
- Cleaning: excluded 2,413 expired/hospice encounters (cannot be
  readmitted); excluded `weight` from analysis (97% missing); recoded
  missing race/medical_specialty as Unknown/Not Specified. Final dataset:
  99,353 encounters.
- Approach: diagnostic/segmentation analysis, compared the 30-day
  readmission rate across age, admission type, length of stay, and
  medication count segments against the hospital-wide benchmark (11.39%).

## Key Findings

1. **Age is a major factor.** Ages 70-90 account for 45% of all 30-day
   readmissions (5,119 of 11,314), both brackets sitting above the 11.39%
   benchmark.
2. **Emergency admissions drive the majority of readmissions.** 55% of all
   30-day readmissions (6,194 of 11,314) come from Emergency-admitted
   patients (11.83% rate); Elective admissions run below benchmark (10.49%).
3. **Length of stay correlates strongly with readmission risk.** Rate
   nearly doubles from 8.39% (1-day stays) to ~14-15% (8-10 day stays).
4. **Medication count shows the same pattern.** Rate rises from 7.61%
   (1-5 medications) to 13.18% (21+ medications) pointing to patient
   complexity as the common thread across all four factors.

## Business Impact
- Estimated total cost of all 30-day readmissions in this dataset:
  **$148.6M** (using a $3,000/day inpatient cost proxy x avg 4.38-day stay).
- Estimated savings opportunity if the age 70-90 segment matched the
  hospital-wide benchmark: **~$4.75M** (361 fewer readmissions).

## Recommendation
Prioritize discharge-planning interventions (post-discharge follow-up
calls, medication reconciliation, specialist review) for patients who are
elderly (70+), Emergency-admitted, have longer stays (8+ days), or high
medication counts (16+). These four factors compound. A patient with
several of these traits represents the highest-risk profile.

## Limitations
- Cost figures use a public benchmark rate, not actual hospital billing
  data.
- The `readmitted` flag doesn't link to the follow-up encounter's own
  length of stay; the cost proxy uses dataset-wide average stay as a
  stand-in.
- Dataset covers 1999-2008; absolute dollar figures may not reflect
  current costs, though the segmentation methodology itself is reusable
  on current data.