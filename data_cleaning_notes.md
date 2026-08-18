# Data Cleaning Notes — Healthcare Readmission Project

## weight
- 98,569 / 101,766 rows (97%) missing, marked as "?"
- Decision: excluded from analysis. Too sparse to impute reliably.

## race
- 2,273 / 101,766 rows (~2%) missing, marked as "?"
- Decision: kept column. Recoded "?" as "Unknown" during analysis
  (race_clean column in the clean_encounters view).

## medical_specialty
- 49,949 / 101,766 rows (~49%) missing, marked as "?"
- Decision: kept column. Recoded "?" as "Not Specified" absence of a
  recorded specialist may itself be a meaningful signal for readmission
  risk (medical_specialty_clean column in the clean_encounters view).

## patient_nbr (duplicates)
- Some patients have multiple encounters (max ~40 for one patient).
- Decision: kept all encounter-level rows. Each row = one hospital
  encounter, the correct unit for this analysis. Limitation: frequently
  -hospitalized patients are slightly overrepresented in aggregate stats.

## discharge_disposition_id (expired/hospice)
- Codes 11, 13, 14 (expired or hospice care) = 2,413 rows (~2.4%)
- Decision: excluded from readmission analysis these patients cannot
  be readmitted, so including them would distort the rate.
- Confirmed against official UCI IDS_mapping.csv: 11=Expired,
  13=Hospice/home, 14=Hospice/medical facility.

## Final cleaning step: clean_encounters view
Created a SQL view combining all cleaning decisions above:
- Kept all original columns (weight retained in raw data but excluded
  from analysis)
- Added race_clean: recodes "?" as "Unknown"
- Added medical_specialty_clean: recodes "?" as "Not Specified"
- Filtered out discharge_disposition_id 11, 13, 14

Result: 99,353 rows (down from 101,766 raw rows; 2,413 excluded).
All analysis queries use clean_encounters, not the raw diabetic_data table.

SQL:
CREATE VIEW clean_encounters AS
SELECT *,
  CASE WHEN race = '?' THEN 'Unknown' ELSE race END AS race_clean,
  CASE WHEN medical_specialty = '?' THEN 'Not Specified' ELSE medical_specialty END AS medical_specialty_clean
FROM diabetic_data
WHERE discharge_disposition_id NOT IN (11, 13, 14);