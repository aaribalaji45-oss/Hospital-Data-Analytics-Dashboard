create database hospital;
use hospital;
create table patients;
select * from hospital_patients limit 10;
select billing_amount from hospital_patients limit 10;
-- Missing values
SELECT
    SUM(patient_id     IS NULL) AS missing_id,
    SUM(visit_date     IS NULL) AS missing_date,
    SUM(department     IS NULL) AS missing_department,
    SUM(age            IS NULL) AS missing_age,
    SUM(gender         IS NULL) AS missing_gender,
    SUM(visit_type     IS NULL) AS missing_visit_type,
    SUM(payment_mode   IS NULL) AS missing_payment,
    SUM(billing_amount IS NULL) AS missing_amount
FROM hospital_patients;

-- Duplicate IDs (should return no rows)
SELECT patient_id, COUNT(*) AS times
FROM hospital_patients
GROUP BY patient_id
HAVING COUNT(*) > 1;

-- Impossible values (should return no rows)
SELECT * FROM hospital_patients
WHERE billing_amount <= 0 OR age < 0 OR age > 110;

-- Departments (each should appear once)
SELECT department, COUNT(*) AS patients
FROM hospital_patients
GROUP BY department;
SELECT
    department,
    COUNT(*)                      AS patients,
    SUM(billing_amount)           AS total_revenue,
    ROUND(AVG(billing_amount), 0) AS avg_revenue_per_patient,
    MAX(billing_amount)           AS highest_bill,
    MIN(billing_amount)           AS lowest_bill
FROM hospital_patients
GROUP BY department
ORDER BY total_revenue DESC;
-- By revenue
SELECT department, SUM(billing_amount) AS total_revenue
FROM patients GROUP BY department ORDER BY total_revenue DESC LIMIT 1;   -- highest

SELECT department, SUM(billing_amount) AS total_revenue
FROM patients GROUP BY department ORDER BY total_revenue ASC LIMIT 1;    -- lowest

-- By patients
SELECT department, COUNT(*) AS patients
FROM patients GROUP BY department ORDER BY patients DESC LIMIT 1;        -- most

SELECT department, COUNT(*) AS patients
FROM patients GROUP BY department ORDER BY patients ASC LIMIT 1;         -- fewest
SELECT
    visit_month,
    COUNT(*)                      AS patients,
    SUM(billing_amount)           AS total_revenue,
    ROUND(AVG(billing_amount), 0) AS avg_bill,
    MAX(billing_amount)           AS highest_bill,
    MIN(billing_amount)           AS lowest_bill
FROM patients
GROUP BY visit_month
ORDER BY visit_month;
