-- ============================================
-- DAY 1: Data profiling & cleaning
-- ============================================

-- Confirm import worked
SELECT COUNT(*) FROM diabetic_data;

-- Check missing values in race
SELECT race, COUNT(*) FROM diabetic_data GROUP BY race;

-- Check missing values in weight
SELECT weight, COUNT(*) FROM diabetic_data GROUP BY weight ORDER BY COUNT(*) DESC LIMIT 5;

-- Check missing values in medical_specialty
SELECT medical_specialty, COUNT(*) FROM diabetic_data GROUP BY medical_specialty ORDER BY COUNT(*) DESC LIMIT 5;

-- Check for duplicate patients (repeat encounters)
SELECT patient_nbr, COUNT(*) as visit_count
FROM diabetic_data
GROUP BY patient_nbr
HAVING COUNT(*) > 1
ORDER BY visit_count DESC
LIMIT 10;

-- Check discharge outcomes (identify expired/hospice encounters)
SELECT discharge_disposition_id, COUNT(*)
FROM diabetic_data
GROUP BY discharge_disposition_id
ORDER BY COUNT(*) DESC;

-- Create cleaned view: excludes expired/hospice, recodes missing race & medical_specialty
CREATE VIEW clean_encounters AS
SELECT *,
  CASE WHEN race = '?' THEN 'Unknown' ELSE race END AS race_clean,
  CASE WHEN medical_specialty = '?' THEN 'Not Specified' ELSE medical_specialty END AS medical_specialty_clean
FROM diabetic_data
WHERE discharge_disposition_id NOT IN (11, 13, 14);

-- Confirm view row count
SELECT COUNT(*) FROM clean_encounters;


-- ============================================
-- DAY 2: Readmission rate analysis
-- ============================================

-- Understand target variable distribution
SELECT readmitted, COUNT(*) FROM clean_encounters GROUP BY readmitted;

-- Overall 30-day readmission rate benchmark
SELECT 
  ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmit_30_rate_pct
FROM clean_encounters;

-- Segment: age
SELECT age,
  COUNT(*) AS total_encounters,
  SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS readmit_30_count,
  ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmit_30_rate_pct
FROM clean_encounters
GROUP BY age
ORDER BY readmit_30_rate_pct DESC;

-- Segment: admission type
SELECT admission_type_id,
  COUNT(*) AS total_encounters,
  SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS readmit_30_count,
  ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmit_30_rate_pct
FROM clean_encounters
GROUP BY admission_type_id
ORDER BY readmit_30_rate_pct DESC;

-- Segment: length of stay
SELECT time_in_hospital,
  COUNT(*) AS total_encounters,
  SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS readmit_30_count,
  ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmit_30_rate_pct
FROM clean_encounters
GROUP BY time_in_hospital
ORDER BY time_in_hospital;

-- Segment: number of medications (bucketed)
SELECT 
  CASE 
    WHEN num_medications <= 5 THEN '1-5'
    WHEN num_medications <= 10 THEN '6-10'
    WHEN num_medications <= 15 THEN '11-15'
    WHEN num_medications <= 20 THEN '16-20'
    ELSE '21+'
  END AS medication_bucket,
  COUNT(*) AS total_encounters,
  SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS readmit_30_count,
  ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS readmit_30_rate_pct
FROM clean_encounters
GROUP BY medication_bucket
ORDER BY MIN(num_medications);

-- Cost proxy: total estimated cost of all 30-day readmissions
-- Assumption: ~$3,000/day average hospital inpatient cost (2025 US benchmark)
SELECT 
  SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS total_readmits,
  ROUND(SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) * (SELECT AVG(time_in_hospital) FROM clean_encounters) * 3000, 0) AS total_estimated_cost_usd
FROM clean_encounters;

-- Cost opportunity: age 70-90 segment vs. benchmark rate
SELECT age,
  COUNT(*) AS encounters,
  SUM(CASE WHEN readmitted='<30' THEN 1 ELSE 0 END) AS actual_readmits,
  ROUND(COUNT(*) * 0.1139, 0) AS expected_readmits_at_benchmark
FROM clean_encounters
WHERE age IN ('[70-80)','[80-90)')
GROUP BY age;