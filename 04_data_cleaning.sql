USE hospital_readmissions;

SELECT
    COUNT(*) AS total_records,
    SUM(race = '?' OR race IS NULL) AS missing_race,
    SUM(weight = '?' OR weight IS NULL) AS missing_weight,
    SUM(payer_code = '?' OR payer_code IS NULL) AS missing_payer,
    SUM(medical_specialty = '?' OR medical_specialty IS NULL)
        AS missing_specialty,
    SUM(diag_1 = '?' OR diag_1 IS NULL) AS missing_diag_1,
    SUM(diag_2 = '?' OR diag_2 IS NULL) AS missing_diag_2,
    SUM(diag_3 = '?' OR diag_3 IS NULL) AS missing_diag_3
FROM diabetic_data;

-- STEP 3: Create cleaned analytical view

CREATE OR REPLACE VIEW cleaned_readmissions AS

SELECT
    d.encounter_id,
    d.patient_nbr,

    -- Patient demographics
    NULLIF(TRIM(d.race), '?') AS race,
    d.gender,
    d.age,

    -- Admission and discharge information
    a.description AS admission_type,
    s.description AS admission_source,
    dd.description AS discharge_disposition,

    -- Hospital utilization
    d.time_in_hospital,
    d.num_lab_procedures,
    d.num_procedures,
    d.num_medications,
    d.number_outpatient,
    d.number_emergency,
    d.number_inpatient,

    -- Insurance information
    NULLIF(TRIM(d.payer_code), '?') AS payer_code,

    -- Diagnosis information
    NULLIF(TRIM(d.diag_1), '?') AS primary_diagnosis,
    NULLIF(TRIM(d.diag_2), '?') AS secondary_diagnosis,
    NULLIF(TRIM(d.diag_3), '?') AS tertiary_diagnosis,
    d.number_diagnoses,

    -- Diabetes management
    d.A1Cresult,
    d.insulin,
    d.diabetesMed,
    d.`change` AS medication_change,

    -- Readmission outcome
    d.readmitted,

    CASE
        WHEN TRIM(d.readmitted) = '<30' THEN 1
        WHEN TRIM(d.readmitted) IN ('>30', 'NO') THEN 0
        ELSE NULL
    END AS readmitted_30_days

FROM diabetic_data d

LEFT JOIN admission_type_lookup a
    ON d.admission_type_id = a.admission_type_id

LEFT JOIN admission_source_lookup s
    ON d.admission_source_id = s.admission_source_id

LEFT JOIN discharge_disposition_lookup dd
    ON d.discharge_disposition_id = dd.discharge_disposition_id;
    
SELECT
    COUNT(*) AS total_encounters,
    COUNT(DISTINCT encounter_id) AS unique_encounters,
    COUNT(DISTINCT patient_nbr) AS unique_patients,
    SUM(readmitted_30_days) AS readmissions_30_days,
    ROUND(AVG(readmitted_30_days) * 100, 2)
        AS readmission_rate_pct,
    ROUND(AVG(time_in_hospital), 2)
        AS avg_length_of_stay,
    SUM(readmitted_30_days IS NULL)
        AS unknown_outcomes
FROM cleaned_readmissions;