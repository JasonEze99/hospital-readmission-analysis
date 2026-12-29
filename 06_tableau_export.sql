USE hospital_readmissions;

SELECT
    age,
    gender,
    race,
    admission_type,
    admission_source,
    discharge_disposition,
    time_in_hospital,
    num_medications,
    num_lab_procedures,
    number_diagnoses,
    number_inpatient,

    CASE
        WHEN number_inpatient = 0 THEN '0 visits'
        WHEN number_inpatient = 1 THEN '1 visit'
        WHEN number_inpatient = 2 THEN '2 visits'
        WHEN number_inpatient = 3 THEN '3 visits'
        WHEN number_inpatient >= 4 THEN '4+ visits'
        ELSE 'Unknown'
    END AS previous_inpatient_visits,

    readmitted_30_days

FROM cleaned_readmissions;