USE hospital_db;

-- 1.Create Specialty look up table
-- The Specialties table will be used to look up and assign a specialty_id to records in the Doctors and Diseases tables. 
-- Referencing this lookup table ensures that each assigned specialty exists and prevents spelling mismatches when joining the tables in queries.
CREATE TABLE Specialties (
    specialty_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(250) NOT NULL UNIQUE
);

-- 2.Insert 22 specialties data using the following command.
INSERT INTO Specialties (name) VALUES
    ('Allergy and Immunology'),
    ('Cardiology'),
    ('Clinical Oncology'),
    ('Dermatology'),
    ('Endocrinology and Diabetes Mellitus'),
    ('Gastroenterology'),
    ('Genitourinary Medicine'),
    ('Geriatric Medicine'),
    ('Haematology'),
    ('Infectious Diseases'),
    ('Nephrology'),
    ('Neurology'),
    ('Neurosurgery'),
    ('Obstetrics and Gynaecology'),
    ('Ophthalmology'),
    ('Otolaryngology'),
    ('Psychiatry'),
    ('Respiratory Medicine'),
    ('Rheumatology'),
    ('Trauma and Orthopaedic Surgery'),
    ('Urology'),
    ('Vascular Surgery');
