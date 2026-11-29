-- 1. Create Diseases table

-- 2. Load data from diseases.txt into Diseases table

-- 3.Assign specialty_id to each disease by join Specialties_name = Diseases.specialty, then set Diseases.specialty_id = Specialties.specialty_id
-- Where Diseases.specialty_id is NULL

-- 4.After assigned specialty_id on Diseases table, Drop the old specialty column from the Diseases table to reduce data redundancy.

USE hospital_db;

CREATE TABLE Diseases (
    disease_id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR (255) NOT NULL,
    specialty_id INT UNSIGNED NULL,
    specialty VARCHAR (255)NULL,
    treatment_guide VARCHAR (255)NULL,
    FOREIGN KEY (specialty_id) REFERENCES Specialties(specialty_id)
);

LOAD DATA LOCAL INFILE 'codes/raw_data/diseases.txt'
INTO TABLE Diseases
CHARACTER SET utf8mb4
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(name, specialty, treatment_guide);

UPDATE Diseases AS di
JOIN Specialties AS sp
    ON sp.name = di.specialty
SET di.specialty_id = sp.specialty_id
WHERE di.specialty_id IS NULL;

ALTER TABLE Diseases DROP COLUMN specialty;



