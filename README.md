# 30-day hospital readmissions among patients with diabetes

**Jason Ezeokobe · MySQL and Tableau Public**

How does the 30-day readmission rate vary with prior inpatient visits, and which groups account for the most readmissions?

**The rate increased from 8.44% with no prior inpatient visits to 30.70% with four or more.** Yet the group with no prior visits accounted for 50.2% of all recorded 30-day readmissions because it was much larger.

[Read the one-page findings and recommendations](Hospital_Readmission_Findings.pdf)

## Interactive Tableau Dashboard

[View Interactive Dashboard](https://public.tableau.com/app/profile/jason.ezeokobe6323/viz/HospitalReadmissionAnalysis_17985090849970/HospitalReadmissionAnalysis)

Explore 30-day hospital readmission patterns using
interactive filters for age, gender, and previous
inpatient visits.
<img width="1097" height="754" alt="dashboard" src="https://github.com/user-attachments/assets/0efb91fc-acd3-48ec-a9e7-69d8b011a2a4" />


## Results by prior inpatient visits

| Prior visits | Hospital stays | Readmissions | Rate |
|---|---:|---:|---:|
| 0 | 67,630 | 5,706 | 8.44% |
| 1 | 19,521 | 2,523 | 12.92% |
| 2 | 7,566 | 1,319 | 17.43% |
| 3 | 3,411 | 692 | 20.29% |
| 4+ | 3,638 | 1,117 | 30.70% |
| **All** | **101,766** | **11,357** | **11.16%** |

Age showed a similar distinction between rate and volume. Ages 20–29 had the highest rate (14.24%), while ages 70–79 accounted for the most readmissions (3,069).

## Data and workflow

I used the [UCI Diabetes 130-US Hospitals dataset](https://archive.ics.uci.edu/dataset/296) covering 1999–2008. The 101,766 encounters represent 71,518 distinct patients.

1. Import diabetic_data.csv into MySQL. Store diagnosis codes as text to preserve nonnumeric codes.
2. Check row counts and distinct encounter IDs. Use IDS_mapping.csv to interpret admission type, admission source and discharge disposition.
3. Join the three lookup tables and flag encounters coded `<30` as 1 and `>30` or `NO` as 0. Check for unknown outcomes before averaging the flag.
4. Compare rates by age, prior inpatient visits, admission type and discharge destination. Compare average length of stay by readmission status.
5. Export 13 fields without encounter or patient IDs for Tableau. Build four KPI cards and five charts with filters for gender, age and prior inpatient visits.

## How to check the dashboard

With all filters cleared, average stay is 4.40 days. Select **4+ visits** with age and gender set to All. The four cards should show 3,638 encounters, 1,117 readmissions, 30.70% and 4.98 days. I verified these values against MySQL. The dashed line stays at the overall rate of 11.16%.

## Interpretation

A review focused only on the highest-rate group would miss much of the total readmission volume. I recommend comparing both counts and rates in recent local data and checking whether differences persist within similar age and prior-use groups.

The denominator includes all encounters, including stays ending in death. Patients can appear more than once. These historical rates are unadjusted and do not establish causation or predict individual outcomes.
