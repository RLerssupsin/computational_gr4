USE hospital_db;

-- 1.Create Treatments table
-- A disease can be treated with more than one medication, and a medication can be used to treat more than one disease. 
-- To handle this many-to-many relationship, add the Treatments table as a junction table linking the Diseases and Medications tables.
CREATE TABLE Treatments (
    treat_id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    disease_id INT UNSIGNED NOT NULL,
    med_id INT UNSIGNED NOT NULL,

    UNIQUE (disease_id, med_id),
    FOREIGN KEY (disease_id) REFERENCES Diseases (disease_id),
    FOREIGN KEY (med_id) REFERENCES Medications (med_id)
);

-- 2.Insert data into the Treatments table by selecting disease_id from the Diseases table and med_id from the Medications table. 
-- Insert one row for each disease–medication pair where the medication’s name appears in that disease’s treatment_guide column in Diseases table.
INSERT INTO Treatments (disease_id, med_id)
SELECT di.disease_id, me.med_id
FROM Diseases AS di
JOIN Medications AS me
    ON FIND_IN_SET(me.name, di.treatment_guide) > 0;
