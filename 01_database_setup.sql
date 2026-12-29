USE hospital_readmissions;

SELECT DATABASE();
SELECT COUNT(*) AS total_records
FROM hospital_readmissions.diabetic_data;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT encounter_id) AS unique_encounters,
    COUNT(DISTINCT patient_nbr) AS unique_patients,
    COUNT(*) - COUNT(DISTINCT encounter_id)
        AS duplicate_or_null_encounters,
    MIN(encounter_id) AS lowest_encounter,
    MAX(encounter_id) AS highest_encounter,
    101766 - COUNT(*) AS missing_records
FROM hospital_readmissions.diabetic_data;
DESCRIBE hospital_readmissions.diabetic_data;
RENAME TABLE hospital_readmissions.diabetic_data
TO hospital_readmissions.diabetic_data_backup;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT encounter_id) AS unique_encounters,
    COUNT(DISTINCT patient_nbr) AS unique_patients
FROM hospital_readmissions.diabetic_data;
SHOW TABLES FROM hospital_readmissions;
USE hospital_readmissions;

RENAME TABLE current_table_name TO diabetic_data;
SELECT COUNT(*) AS total_records
FROM diabetic_data;