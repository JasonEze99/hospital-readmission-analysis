USE hospital_readmissions;

-- Analysis 1: Readmission rates by age group

SELECT
    age AS age_group,
    COUNT(*) AS total_encounters,
    SUM(readmitted_30_days) AS total_readmissions,
    ROUND(AVG(readmitted_30_days) * 100, 2)
        AS readmission_rate_pct,
    ROUND(AVG(time_in_hospital), 2)
        AS avg_length_of_stay
FROM cleaned_readmissions
GROUP BY age
ORDER BY readmission_rate_pct DESC;

-- Analysis 2: Previous inpatient utilization

SELECT
    CASE
        WHEN number_inpatient = 0 THEN '0 visits'
        WHEN number_inpatient = 1 THEN '1 visit'
        WHEN number_inpatient = 2 THEN '2 visits'
        WHEN number_inpatient = 3 THEN '3 visits'
        WHEN number_inpatient >= 4 THEN '4+ visits'
        ELSE 'Unknown'
    END AS previous_inpatient_visits,

    COUNT(*) AS total_encounters,

    SUM(readmitted_30_days) AS total_readmissions,

    ROUND(AVG(readmitted_30_days) * 100, 2)
        AS readmission_rate_pct,

    ROUND(AVG(time_in_hospital), 2)
        AS avg_length_of_stay

FROM cleaned_readmissions

GROUP BY previous_inpatient_visits

ORDER BY previous_inpatient_visits;

-- Analysis 3: Length of stay vs. readmission

SELECT
    CASE
        WHEN readmitted_30_days = 1
            THEN 'Readmitted within 30 days'
        WHEN readmitted_30_days = 0
            THEN 'No readmission within 30 days'
    END AS readmission_status,

    COUNT(*) AS total_encounters,

    ROUND(AVG(time_in_hospital), 2)
        AS avg_length_of_stay,

    ROUND(AVG(num_medications), 2)
        AS avg_medications,

    ROUND(AVG(num_lab_procedures), 2)
        AS avg_lab_procedures,

    ROUND(AVG(number_diagnoses), 2)
        AS avg_diagnoses

FROM cleaned_readmissions

WHERE readmitted_30_days IS NOT NULL

GROUP BY readmission_status;

-- Analysis 4: Readmission by admission type

SELECT
    COALESCE(admission_type, 'Unknown')
        AS admission_category,

    COUNT(*) AS total_encounters,

    SUM(readmitted_30_days) AS total_readmissions,

    ROUND(AVG(readmitted_30_days) * 100, 2)
        AS readmission_rate_pct,

    ROUND(AVG(time_in_hospital), 2)
        AS avg_length_of_stay,

    ROUND(AVG(num_medications), 2)
        AS avg_medications

FROM cleaned_readmissions

WHERE readmitted_30_days IS NOT NULL

GROUP BY admission_category

ORDER BY readmission_rate_pct DESC;

-- Analysis 5: Readmission by discharge destination

SELECT
    COALESCE(discharge_disposition, 'Unknown')
        AS discharge_destination,

    COUNT(*) AS total_encounters,

    SUM(readmitted_30_days)
        AS total_readmissions,

    ROUND(AVG(readmitted_30_days) * 100, 2)
        AS readmission_rate_pct,

    ROUND(AVG(time_in_hospital), 2)
        AS avg_length_of_stay

FROM cleaned_readmissions

WHERE readmitted_30_days IS NOT NULL

GROUP BY discharge_destination

HAVING COUNT(*) >= 100

ORDER BY readmission_rate_pct DESC;