**Readmission Rate Analysis**

## Business framing
- Type of analysis: diagnostic/segmentation identifying which patient
  segments have elevated 30-day readmission rates. Not predictive modeling.
- Business problem: hospitals are financially penalized (via CMS) for
  30-day readmissions. Goal: find where risk concentrates so the hospital
  can target interventions instead of spreading resources evenly.

## Target variable: readmitted
- <30 (readmitted within 30 days): 11,314
- >30 (readmitted after 30 days): 35,502
- NO (not readmitted): 52,537
- Total: 99,353 (matches clean_encounters row count)

## Benchmark: overall 30-day readmission rate
Result: 11.39% the baseline every segment is compared against.

## Segment: age
| Age group | Encounters | Readmits (<30) | Rate |
|---|---|---|---|
| [20-30) | 1,649 | 236 | 14.31% |
| [80-90) | 16,436 | 2,065 | 12.56% |
| [70-80) | 25,335 | 3,054 | 12.05% |
| [90-100) | 2,590 | 308 | 11.89% |
| [60-70) | 22,062 | 2,493 | 11.30% |
| [30-40) | 3,764 | 424 | 11.26% |
| [40-50) | 9,607 | 1,024 | 10.66% |
| [50-60) | 17,060 | 1,667 | 9.77% |
| [10-20) | 690 | 40 | 5.80% |
| [0-10) | 160 | 3 | 1.88% |

Finding: ages 70-90 combined = 45% of all 30-day readmissions (5,119 of
11,314), both above benchmark. Highest-priority segment: elevated rate
AND largest volume. Age 20-30 has the single highest rate (14.31%) but
low volume (n=1,649) lower total impact.

## Segment: admission_type_id
Mapping: 1=Emergency, 2=Urgent, 3=Elective, 4=Newborn, 5=Not Available,
6=NULL, 7=Trauma Center, 8=Not Mapped

| Type | Encounters | Readmits | Rate |
|---|---|---|---|
| Emergency | 52,375 | 6,194 | 11.83% |
| Urgent | 18,136 | 2,058 | 11.35% |
| Elective | 18,669 | 1,958 | 10.49% |

Finding: Emergency admissions = 55% of all 30-day readmissions (6,194 of
11,314) and sit above benchmark. Elective admissions run below benchmark.

## Segment: time_in_hospital (length of stay)
| Days | Rate | Days | Rate |
|---|---|---|---|
| 1 | 8.39% | 8 | 14.58% |
| 2 | 10.09% | 9 | 14.28% |
| 3 | 10.80% | 10 | 14.81% |
| 4 | 11.99% | 11-14 | noisier, small n |
| 5 | 12.27% | | |
| 6 | 12.86% | | |
| 7 | 13.11% | | |

Finding: readmission rate rises steadily with length of stay, from 8.39%
(1-day) to ~14-15% (8-10 day). Suggests longer stays = more complex
patients = higher risk.

## Segment: num_medications
| Bucket | Rate |
|---|---|
| 1-5 | 7.61% |
| 6-10 | 9.60% |
| 11-15 | 11.08% |
| 16-20 | 12.41% |
| 21+ | 13.18% |

Finding: readmission rate roughly doubles from lowest to highest
medication bucket same pattern as length of stay, both point to
patient complexity as a driver.

## Cost proxy & business impact
Assumption: ~$3,000/day average hospital inpatient cost (2025 US
benchmark), applied to avg length of stay (4.38 days) as a proxy.

Total estimated cost of all 30-day readmissions: $148,636,532

Opportunity — age 70-90 segment:
| Age | Encounters | Actual | Expected at benchmark | Excess |
|---|---|---|---|---|
| [70-80) | 25,335 | 3,054 | 2,886 | 168 |
| [80-90) | 16,436 | 2,065 | 1,872 | 193 |
Total excess: 361 readmissions -> ~$4.74M estimated savings opportunity

RECOMMENDATION: Prioritize discharge-planning interventions for patients
aged 70+, particularly Emergency admissions, long stays (8+ days), or
high medication counts (16+).