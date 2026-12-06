-- Part2 SQL Queries for Data Extraction:
-- Table aliases used in the queries:
-- •	hosp = Hospitals
-- •	doc = Doctors
-- •	pt = Patients
-- •	med = Medications
-- •	pres = Prescriptions 
-- •	spec = Specialties
-- •	dis = Diseases
-- •	appt = Appointments
-- •	trt = Treatments
-- •	lt = Lab_tests
-- •	lr = Lab_results

-- 1.Adding new patient Oliver Bennett into patients table
INSERT INTO Patients (name, DOB, address)
SELECT  'Oliver Bennett',
        '1987-09-16',
        '24 Willowmere Lane, Exeter, EX4 7DP'
        ;
Call selecting_doctor();        
-- Checking weather the patient has been added
SELECT * FROM Patients WHERE `name` = 'Oliver Bennett';

-- 2.Modify address of patient_id 10 to '47 Willowmere Close, Exeter, EX4 7XZ'
UPDATE Patients
SET address = '47 Willowmere Close, Exeter, EX4 7XZ'
WHERE patient_id = 10;
-- Checking weather the patient's address has been updated
SELECT `name`, `address` FROM Patients WHERE Patient_id = 10;

-- 3.Print list of all patients's posting information mail registered to doctors based at hospital_id 20
-- that could be used for posting information mail to all of one hospital’s registered patients.
SELECT pt.patient_id, pt.name as patient_name, pt.address as patient_address, 
    doc.name as registered_doctor ,hosp.hospital_id, hosp.name as hospital_based 
FROM Patients as pt 
LEFT JOIN Doctors as doc
ON pt.doctor_id = doc.doctor_id
LEFT JOIN Hospitals as hosp
ON doc.hospital_id = hosp.hospital_id 
WHERE doc.hospital_id = 20; 

--4.Print a list of all doctors based at Teaching hospitals 
--which were accredited between 2015-2024.
SELECT doc.doctor_id, doc.name as doctor_name, hosp.name as hospital_name, 
    hosp.hospital_type, hosp.accreditation_year
FROM Doctors as doc
LEFT JOIN Hospitals as hosp
ON doc.hospital_id = hosp.hospital_id
WHERE hosp.hospital_type = 'Teaching' 
AND hosp.accreditation_year BETWEEN 2015 AND 2024;

-- 5.List all patients who may have a particular disease based 
-- on they have been prescribed 'Cetirizine'.
SELECT pt.patient_id, pt.name as patient_name, dis.name as Disease, med.name as medication 
FROM Patients as pt
INNER JOIN Prescriptions as pres
ON pt.patient_id = pres.patient_id
LEFT JOIN Treatments as trt 
ON pres.med_id = trt.med_id
LEFT JOIN Medications as med
ON trt.med_id = med.med_id
LEFT JOIN Diseases as dis
ON trt.disease_id = dis.disease_id
Where med.name = 'Cetirizine';

--6. List all doctors based at who specialize in Acute otitis media.
SELECT doc.doctor_id, doc.name as doctor_name, spec.name as specialty, dis.name as disease 
FROM Doctors as doc
INNER JOIN Diseases as dis
ON doc.specialty_id = dis.specialty_id
LEFT JOIN Specialties as spec
ON doc.specialty_id = spec.specialty_id
WHERE dis.name = 'Acute otitis media';

--7. List all lab results for all patients over the age of 60.
SELECT lr.result_id as lab_result_id, pt.name as patient_name, TIMESTAMPDIFF(YEAR, pt.DOB, CURDATE()) AS age,
    lt.test_name as test_name, lr.result as lab_result, lr.date as reported_date
From Lab_results as lr
INNER JOIN Patients as pt
ON lr.patient_id = pt.patient_id
LEFT JOIN Lab_tests as lt
ON lr.test_id = lt.test_id
WHERE TIMESTAMPDIFF(YEAR, pt.DOB, CURDATE()) > 60;

--8.Print a list of all appointments for a patient_id 10.
SELECT appt.appoint_id as appointment_id, pt.name as patient_name, appt.date as appointment_date,
    appt.time as appointment_time
FROM Appointments as appt
INNER JOIN Patients as pt
ON appt.patient_id = pt.patient_id
WHERE pt.patient_id = 10;

--9.Print a list of all appointments for a docotr_id 20.
SELECT appt.appoint_id as appointment_id, doc.name as doctor_name, appt.date as appointment_date,
    appt.time as appointment_time
FROM Appointments as appt
INNER JOIN Doctors as doc
ON appt.doctor_id = doc.doctor_id
WHERE doc.doctor_id = 20;

--10.	Print all prescriptions made from a hospital_id 20 
-- ordered alphabetically by the name of the medication being prescribed 
-- The output of this SQL query will include 4 columns: medication_name, prescribed_doctor, patient_name, hospital_name

SELECT med.name as medication_name, doc.name as prescribed_doctor,
    pt.name as patient_name, hosp.name as hospital_name
FROM Prescriptions as pres
INNER JOIN Doctors as doc
ON pres.doctor_id = doc.doctor_id
LEFT JOIN Hospitals as hosp
ON doc.hospital_id = hosp.hospital_id
INNER JOIN Patients as pt
ON pres.patient_id = pt.patient_id
LEFT JOIN Medications as med
ON pres.med_id = med.med_id
WHERE hosp.hospital_id = 20
ORDER BY med.name ASC;

-- 11.	Print a list of all lab results from all hospitals that 
-- were accredited between 2013-2020.

SELECT lr.result_id as lab_result_id, lt.test_name, lr.result as lab_result, hosp.name as hospital,
    hosp.accreditation_year
FROM Lab_results as lr
INNER JOIN Doctors as doc
ON lr.doctor_id = doc.doctor_id
LEFT JOIN Hospitals as hosp
ON doc.hospital_id = hosp.hospital_id
LEFT JOIN Lab_tests as lt
ON lr.test_id = lt.test_id
WHERE hosp.accreditation_year BETWEEN 2013 and 2020;

--12. Identify which doctor has made the most prescriptions.
SELECT doc.doctor_id, doc.name as doctor_name, count(pres.prescript_id) as number_of_prescriptions
FROM Prescriptions as pres
LEFT JOIN Doctors as doc
ON pres.doctor_id = doc.doctor_id
GROUP BY pres.doctor_id
ORDER BY count(pres.prescript_id) DESC
LIMIT 1;

--13.Print a list of all doctors at the hospital with biggest size (number of beds).
SELECT doc.doctor_id, doc.name as doctor_name, hosp.name as hospital, hosp.number_of_beds
FROM Doctors as doc
INNER JOIN Hospitals as hosp
ON doc.hospital_id = hosp.hospital_id
WHERE hosp.number_of_beds = (SELECT max(number_of_beds) from Hospitals);

-- 14.A list of all hospital names which were accredited prior to 2015 and 
-- do have Emergency Service facilities.
SELECT name as hospital_name, accreditation_year,
    emergency_services 
FROM Hospitals
WHERE accreditation_year < 2015 AND emergency_services = TRUE;

-- 15.A list of patients registered with doctors who are based at 
-- hospital with <400 beds.
SELECT pt.patient_id, pt.name as patient_name, doc.name as doctor_name, hosp.name as hospital,
    hosp.number_of_beds
FROM Patients as pt
INNER JOIN Doctors as doc
ON pt.doctor_id = doc.doctor_id
LEFT JOIN Hospitals as hosp
ON doc.hospital_id = hosp.hospital_id
WHERE hosp.number_of_beds < 400;
