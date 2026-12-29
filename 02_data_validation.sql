USE hospital_readmissions;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT encounter_id) AS unique_encounters,
    COUNT(DISTINCT patient_nbr) AS unique_patients,
    101766 - COUNT(*) AS missing_records
FROM diabetic_data;