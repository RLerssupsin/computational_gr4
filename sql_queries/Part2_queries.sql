-- 1.Adding new patient Oliver Bennett into patients table
INSERT INTO Patients (name, DOB, address)
SELECT  'Oliver Bennett',
        '1987-09-16',
        '24 Willowmere Lane, Exeter'
        ;
Call selecting_doctor();        
-- Checking if the patient has been added
SELECT * FROM Patients WHERE `name` = 'Oliver Bennett';

-- 2.Modify address of patient_id 10 to 24 Willowmere Lane, Exeter
UPDATE Patients
SET address = '24 Willowmere Lane, Exeter'
WHERE patient_id = 10;
-- Checking weather the patient's address has been updated
SELECT `name`, `address` FROM Patients WHERE Patient_id = 10;

-- 3.Print list of all patients's posting information mail registered to doctors based at hospital_id = 20
SELECT pa.patient_id as Patient_ID, pa.name as Patient_name, pa.address as Patient_address, 
    do.name as Registered_doctor , ho.name as Hospital_based from Patients as pa 
LEFT JOIN Doctors as do
ON pa.doctor_id = do.doctor_id
LEFT JOIN Hospitals as ho
ON do.hospital_id = ho.hospital_id 
WHERE do.hospital_id = 20; 

--4.Print a list of all doctors based at Teaching hospitals 
--which were accredited between 2015-2024.
SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, ho.name as Hospital, 
    ho.hospital_type as Hospital_type, ho.accreditation_year as Accreditation_year
FROM Doctors as do
LEFT JOIN Hospitals as ho
ON do.hospital_id = ho.hospital_id
WHERE ho.hospital_type = 'Teaching' 
AND ho.accreditation_year BETWEEN 2015 AND 2024;

-- 5.List all patients who may have a particular disease based 
--on which medication they have been prescribed.
SELECT pa.patient_id as Patirnt_ID, pa.name as Patient_name, di.name as Disease, me.name as Medication FROM Patients as pa
INNER JOIN Prescriptions as pr
ON pa.patient_id = pr.patient_id
LEFT JOIN Treatments as tr 
ON pr.med_id = tr.med_id
LEFT JOIN Medications as me
ON tr.med_id = me.med_id
LEFT JOIN Diseases as di
ON tr.disease_id = di.disease_id
Where me.name = 'Cetirizine';

--6. List all doctors based at who specialize in a particular disease.
SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, sp.name as Specialty, di.name as Disease from Doctors as do
INNER JOIN Diseases as di
ON do.specialty_id = di.specialty_id
LEFT JOIN Specialties as sp
ON do.specialty_id = sp.specialty_id
WHERE di.name = 'Type 2 diabetes mellitus';

--7. List all lab results for all patients over the age of 60.
SELECT re.result_id as Lab_result_ID, pa.name as Patient_name, TIMESTAMPDIFF(YEAR, pa.DOB, CURDATE()) AS Age,
    te.test_name as Test_name, re.result as Result, re.date as Reported_date
From Lab_results as re
INNER JOIN Patients as pa
ON re.patient_id = pa.patient_id
LEFT JOIN Lab_tests as te
ON re.test_id = te.test_id
WHERE TIMESTAMPDIFF(YEAR, pa.DOB, CURDATE()) > 60;

--8.Print a list of all appointments for a given patient.
SELECT ap.appoint_id as Appointment_ID, pa.name as Patient_name, ap.date as Appointment_date,
    ap.time as Appointment_time
FROM Appointments as ap
INNER JOIN Patients as pa
ON ap.patient_id = pa.patient_id
WHERE pa.patient_id = 10;

--9.Print a list of all appointments for a given doctor.
SELECT ap.appoint_id as Appointment_ID, do.name as Doctor_name, ap.date as Appointment_date,
    ap.time as Appointment_time
FROM Appointments as ap
INNER JOIN Doctors as do
ON ap.doctor_id = do.doctor_id
WHERE do.doctor_id = 20;

--10.	Print all prescriptions made from a particular hospital 
--ordered alphabetically by the name of the medication being prescribed 
-- The output of this SQL query should include only these 4 columns: 
--the medication name, the name of doctor who prescribed it, 
--the name of the patient, and the name of hospital.

SELECT pr.prescript_id as Prescription_ID, me.name as Medication_name, do.name as Prescribed_doctor,
    pa.name as Patient_name, ho.name as Hospital
FROM Prescriptions as pr
INNER JOIN Doctors as do
ON pr.doctor_id = do.doctor_id
LEFT JOIN Hospitals as ho
ON do.hospital_id = ho.hospital_id
INNER JOIN Patients as pa
ON pr.patient_id = pa.patient_id
LEFT JOIN Medications as me
ON pr.med_id = me.med_id
WHERE ho.hospital_id = 20
ORDER BY me.name ASC;

-- 11.	Print a list of all lab results from all hospitals that 
--were accredited between 2013-2020.

SELECT re.result_id as Lab_result_ID, te.test_name as Test_name, re.result as Result, ho.name as Hospital,
    ho.accreditation_year as Accreditation_year
From Lab_results as re
INNER JOIN Doctors as do
ON re.doctor_id = do.doctor_id
LEFT JOIN Hospitals as ho
ON do.hospital_id = ho.hospital_id
LEFT JOIN Lab_tests as te
ON re.test_id = te.test_id
WHERE ho.accreditation_year BETWEEN 2013 and 2020;

--12. Identify which doctor has made the most prescriptions.
SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, count(pr.prescript_id) as Number_of_prescriptions
FROM Prescriptions as pr
LEFT JOIN Doctors as do
ON pr.doctor_id = do.doctor_id
GROUP BY pr.doctor_id
ORDER BY count(pr.prescript_id) DESC
LIMIT 1;

--13.Print a list of all doctors at the hospital with biggest size (number of beds).
SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, ho.name as Hospital, ho.number_of_beds as number_of_beds
FROM Doctors as do
INNER JOIN Hospitals as ho
ON do.hospital_id = ho.hospital_id
WHERE ho.number_of_beds = (SELECT max(number_of_beds) from Hospitals);

-- 14.A list of all hospital names which were accredited prior to 2015 and 
--do have Emergency Service facilities.
SELECT hospital_id as Hospital_ID, `name` as Hospital_name, accreditation_year as Accreditation_year,
    emergency_services as Emergency_service 
FROM Hospitals
WHERE accreditation_year < 2015 AND emergency_services = TRUE;

--15.A list of patients registered with doctors who are based at 
--hospital with <400 beds.
SELECT pa.patient_id as Patient_ID, pa.name as Patient_name, do.name as Doctor_name, ho.name as Hospital,
    ho.number_of_beds as Number_of_beds
FROM Patients as pa
INNER JOIN Doctors as do
ON pa.doctor_id = do.doctor_id
LEFT JOIN Hospitals as ho
ON do.hospital_id = ho.hospital_id
WHERE ho.number_of_beds < 400;
