-- SQL Queries for Data Extraction:

 -- 1. Print a list of all doctors from a particular hospital
    
       SELECT do.doctor_id, do.name as Doctor_name, ho.name as Hospital_name
       FROM Doctors as do
       INNER JOIN Hospitals as ho
       ON do.hospital_id = ho.hospital_id
       WHERE do.hospital_id = 4;

  -- 2. Print a list of all prescriptions for a particular patient, ordered by the prescription date
       
        SELECT pr.prescript_id, pa.patient_id, pa.name, pr.date as prescribed_date
        FROM Prescriptions as pr
        LEFT JOIN Patients as pa
        ON pr.patient_id = pa.patient_id
        WHERE pa.patient_id = 141
        ORDER BY date
        ASC;

 -- 3. Print a list of all prescriptions that a particular doctor has prescribed

       SELECT pr.prescript_id, do.doctor_id, do.name as Doctor_name
       FROM Prescriptions as pr
       LEFT JOIN Doctors as do
       ON pr.doctor_id = do.doctor_id
       WHERE do.doctor_id = 25;

-- 4. Print a table showing all prescriptions ordered by patient name alphabetically

      SELECT pa.name as Patient_name, pr.prescript_id as Prescription_ID, me.name as Medication, pr.date as Prescribed_date, do.name as Doctor_name 
      FROM Prescriptions as pr
      LEFT JOIN Patients as pa
      ON pa.patient_id = pr.patient_id 
      LEFT JOIN Medications as me
      ON pr.med_id = me.med_id
      LEFT JOIN Doctors as do
      ON pr.doctor_id = do.doctor_id
      ORDER BY pa.name
      ASC;
