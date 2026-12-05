-- Part1 SQL Queries for Data Extraction:
-- Table aliases used in the queries:
-- •	hosp = Hospitals
-- •	doc = Doctors
-- •	pt = Patients
-- •	med = Medications
-- •	pres = Prescriptions 

 -- 1. Print a list of all doctors from a hospital_id 4
    
       SELECT doc.doctor_id, doc.name as doctor_name, hosp.hospital_id, hosp.name as hospital_name
       FROM Doctors as doc
       INNER JOIN Hospitals as hosp
       ON doc.hospital_id = hosp.hospital_id
       WHERE doc.hospital_id = 4;

  -- 2. Print a list of all prescriptions for a patient_id 141, ordered by the prescription date
       
        SELECT pres.prescript_id, pt.patient_id, pt.name as patient_name, pres.date as prescribed_date
        FROM Prescriptions as pres
        LEFT JOIN Patients as pt
        ON pres.patient_id = pt.patient_id
        WHERE pt.patient_id = 141
        ORDER BY date
        ASC;

 -- 3. Print a list of all prescriptions that a doctor_id 25 has prescribed

       SELECT pres.prescript_id, doc.doctor_id, doc.name as doctor_name
       FROM Prescriptions as pres
       LEFT JOIN Doctors as doc
       ON pres.doctor_id = doc.doctor_id
       WHERE doc.doctor_id = 25;

-- 4. Print a table showing all prescriptions ordered by patient name alphabetically

      SELECT pt.name as patient_name, pres.prescript_id as prescription_id, med.name as medication, pres.date as prescribed_date, doc.name as doctor_name 
      FROM Prescriptions as pres
      LEFT JOIN Patients as pt
      ON pt.patient_id = pres.patient_id 
      LEFT JOIN Medications as med
      ON pres.med_id = med.med_id
      LEFT JOIN Doctors as doc
      ON pres.doctor_id = doc.doctor_id
      ORDER BY pt.name
      ASC;
