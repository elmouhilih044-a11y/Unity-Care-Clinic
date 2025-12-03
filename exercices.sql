-- 1/
INSERT INTO patients(first_name,last_name,date_of_birth,gender,phone_number)
VALUES('Alex','Johnson','1990-07-15','Male','1234567890');

-- 2/
SELECT department_name,location FROM departments;

-- 3/
SELECT * FROM departments
ORDER BY date_of_birth;

-- 4/
SELECT DISTINCT gender FROM patients;

-- 5/
SELECT * FROM doctors
LIMIT 3;

-- 6/
SELECT * FROM patients
WHERE year(date_of_birth)>2000;

-- 7/
SELECT * FROM doctors 
WHERE specialization='Cardiologist' OR specialization='Neurologist';

-- 8/
SELECT * FROM admissions
WHERE admission_date BETWEEN '2024-12-01'and'2024-12-07';
-- 9/
SELECT*,
case
        when timestampdiff(year, date_of_birth, curdate()) < 18 then 'child'
        when timestampdiff(year, date_of_birth, curdate()) between 18 and 64 then 'adult'
        when timestampdiff(year, date_of_birth, curdate()) >= 65 then 'senior'
    end as age_category from
    patients;

-- 10/
SELECT COUNT(*) AS total
FROM appointments;

-- 11/
SELECT department_id,COUNT(*) FROM doctors GROUP by department_id;
-- 12/
SELECT AVG(timestampdiff(year,date_of_birth,curdate()))
FROM patients;

-- 13/
SELECT MAX(appointment_date)FROM appointments;

-- 14/
SELECT room_id, SUM(1) AS total_admission
FROM admissions
GROUP BY room_id

-- 15/
SELECT * FROM patients
WHERE email IS NULL;

-- 16/
SELECT d.first_name AS nameDoctor,p.first_name AS nameDepartment,a.appointment_date
FROM doctors AS d
INNER JOIN appointments as a
ON d.docter_id=a.docter_id
INNER JOIN patients AS p
ON p.patient_id=a.patient_id

-- 17/
DELETE FROM appointments WHERE year(appointment_date)<2024;

-- 18/
UPDATE departments
SET department_name='Cancer Treatment'
WHERE department_name='Oncology';

-- 19/
SELECT gender ,COUNT(gender) AS total
FROM patients
GROUP BY gender
HAVING total>=2;

-- 20/
CREATE VIEW admissions_active AS 
SELECT *  FROM admissions
WHERE discharge_date IS NULL;

-- bonus 1
SELECT patients.first_name,doctors.first_name
FROM prescriptions
INNER JOIN patients
ON prescriptions.patient_id=patients.patient_id
INNER JOIN doctors
ON doctors.docter_id=prescriptions.docter_id;


-- bonus 2
SELECT a.appointment_date,
a.reason as title,
dr.first_name,
dr.specialization,
d.department_name 
FROM appointments as a
INNER JOIN doctors as dr 
ON a.docter_id=dr.docter_id
INNER JOIN departments as d
ON dr.department_id=d.department_id

-- bonus 3
SELECT m.medication_name ,d.first_name AS doctor
FROM prescriptions AS p
INNER JOIN doctors AS d
ON p.docter_id=d.docter_id
INNER JOIN medications AS m
ON p.medication_id=m.medication_id;


-- bonus 4
SELECT patients.first_name AS name_patient,admissions.admission_date,rooms.room_number
FROM patients
INNER JOIN admissions
ON patients.patient_id=admissions.patient_id
INNER JOIN rooms
ON rooms.room_id=admissions.room_id


-- bonus 5

SELECT departments.department_name,COUNT(patients.patient_id) AS nombrePatient
FROM departments
INNER JOIN doctors
ON departments.department_id=doctors.department_id
INNER JOIN prescriptions
ON prescriptions.docter_id=doctors.docter_id
INNER JOIN patients
ON prescriptions.patient_id=patients.patient_id
INNER JOIN admissions
ON admissions.patient_id=patients.patient_id
GROUP BY departments.department_name
