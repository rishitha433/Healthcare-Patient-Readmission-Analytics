-- 1. Overall 30-day readmission analysis

SELECT
    COUNT(*) AS total_encounters,
    SUM(readmitted_30d = 1) AS readmitted_within_30_days,
    SUM(readmitted_30d = 0) AS not_readmitted_within_30_days,
    ROUND(
        AVG(readmitted_30d) * 100,
        2
    ) AS readmission_rate_percentage
FROM hospital_encounters;

-- 2. Readmission by age group

SELECT
    age,
    COUNT(*) AS total_encounters,
    SUM(readmitted_30d = 1) AS readmitted_within_30_days,
    ROUND(
        AVG(readmitted_30d) * 100,
        2
    ) AS readmission_rate_percentage
FROM hospital_encounters
GROUP BY age
ORDER BY age;

-- 3. Readmission by admission type

SELECT
    CASE admission_type_id
        WHEN 1 THEN 'Emergency'
        WHEN 2 THEN 'Urgent'
        WHEN 3 THEN 'Elective'
        WHEN 4 THEN 'Newborn'
        WHEN 5 THEN 'Not Available'
        WHEN 6 THEN 'NULL Category'
        WHEN 7 THEN 'Trauma Center'
        WHEN 8 THEN 'Not Mapped'
        ELSE 'Other'
    END AS admission_type,

    COUNT(*) AS total_encounters,

    SUM(readmitted_30d = 1) AS readmitted_within_30_days,

    ROUND(
        AVG(readmitted_30d) * 100,
        2
    ) AS readmission_rate_percentage

FROM hospital_encounters
GROUP BY admission_type_id
ORDER BY readmission_rate_percentage DESC;

-- 4. Medication changes and readmission

SELECT
    `change` AS medication_changed,
    COUNT(*) AS total_encounters,
    SUM(readmitted_30d = 1) AS readmitted_within_30_days,
    ROUND(
        AVG(readmitted_30d) * 100,
        2
    ) AS readmission_rate_percentage
FROM hospital_encounters
GROUP BY `change`;

-- 5. Repeat patient visit analysis

SELECT
    CASE
        WHEN total_visits = 1 THEN '1 Visit'
        WHEN total_visits = 2 THEN '2 Visits'
        WHEN total_visits BETWEEN 3 AND 5 THEN '3-5 Visits'
        ELSE 'More than 5 Visits'
    END AS visit_category,

    COUNT(*) AS number_of_patients

FROM (
    SELECT
        patient_nbr,
        COUNT(*) AS total_visits
    FROM hospital_encounters
    GROUP BY patient_nbr
) AS patient_visits

GROUP BY visit_category
ORDER BY MIN(total_visits);

-- 6. Utilization and readmission analysis

SELECT
    risk_tier,
    COUNT(*) AS total_encounters,
    SUM(readmitted_30d = 1) AS readmitted_within_30_days,

    ROUND(
        AVG(readmitted_30d) * 100,
        2
    ) AS readmission_rate_percentage,

    ROUND(
        AVG(prior_utilization_total),
        2
    ) AS average_prior_utilization

FROM hospital_encounters
GROUP BY risk_tier
ORDER BY average_prior_utilization DESC;

-- 7. Readmission by gender

SELECT
    gender,
    COUNT(*) AS total_encounters,
    SUM(readmitted_30d = 1) AS readmitted_within_30_days,

    ROUND(
        AVG(readmitted_30d) * 100,
        2
    ) AS readmission_rate_percentage

FROM hospital_encounters
GROUP BY gender;

-- 8. Readmission by discharge disposition

SELECT
    discharge_disposition_id,
    COUNT(*) AS total_encounters,
    SUM(readmitted_30d = 1) AS readmitted_within_30_days,

    ROUND(
        AVG(readmitted_30d) * 100,
        2
    ) AS readmission_rate_percentage

FROM hospital_encounters
GROUP BY discharge_disposition_id
ORDER BY readmission_rate_percentage DESC;

-- 9. Average hospital stay analysis

SELECT
    readmitted,
    COUNT(*) AS total_encounters,

    ROUND(
        AVG(time_in_hospital),
        2
    ) AS average_hospital_stay,

    MIN(time_in_hospital) AS minimum_stay,
    MAX(time_in_hospital) AS maximum_stay

FROM hospital_encounters
GROUP BY readmitted
ORDER BY average_hospital_stay DESC;

