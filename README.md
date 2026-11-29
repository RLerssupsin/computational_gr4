<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
  <img alt="Exeter university logo." src="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
</picture>

# Project Title: hospital_db


---
>The group project part of Computational_skill module in MSc Health Data Science, University of Exeter

<details>
<summary> Group's members </summary>

| No.  | Name                    |    Program                          | Student ID |
|-----:|-------------------------|-------------------------------------|-|
|     1|Hanafi Najeebah          |MSc Health Data Science              | |760088245
|     2|Jaroenphol Nuttaporn     |MSc Health Data Science              | |
|     3|Rushanai Lerssupsin      |Genomic Medicine (Data Science)      | |
|     4|Salem Farah Salem        |Genomic Medicine (Data Science)      | |
|     5|Walker Tabitha           |MSc Health Data Science              | |

</details>

## Project Overview

This project entails the development of a relational Hospital Database built in MySQL, an Entity-Relationaship Diagram (ERD), a README page, a GitHub website page and a TeamPortfolio folder all in one public GitHub repository. The database is designed to manage hospital-related data such as maintaining records of hospitals, doctors, patients and all other relevant and confidential information surrounding them. It models hospitals at the top of the database structure linking to other tables including the doctors attending at the hospitals, patients, their disease diagnosis, appointments, lab tests and results, prescriptions and medications. The project also ran SQL queries to investigate table relationships and functionality such as look ups of doctors, patients, prescriptions, appointments and lab results by hospital, doctor name or id, patient name or id or diseases. SQL queries that return filters such as searching the database for hospitals by accreditation date, bed count etc and updating data e.g. adding a patient and changing an address are also included. 

The project aims to demonstrate the use of SQL in designing a structured database, establishing relationships between entities, efficient retrieval process and properly managing healthcare records all in one public repository on GitHub by the various group members.

## Objectives

This project builds a relational hospital database in MySQL. our aims were to:

1. Plan an Entity Relationship Diagram (ERD) to show how the tables connect and to visualise the overall database(hospital_db)
2. Create tables for hospitals, doctors, patients,specialties, medications, prescriptions, diseases, treatments, appointments, lab tests and lab results
3. Fill the tables with realistic AI generated data: 40 hospitals, 100 doctors, 600 patients, 30 medications and 500 prescriptions from the past two years
4. Link the tables with primary and foreign keys, so each doctor works at one hospital and each patient is registered with one doctor
5. Connect all the tables into one database
6. Write SQL queries that explore the finished database and answer the questions in the brief
7.  Export the finished database as a .sql file with mysqldump
8.   Work as a team through a shared GitHub repository, using branches and pull requests to add our tables, queries and README


## Database structure

The database `hospital_db` has 11 tables:

| Table | What it stores | Columns |
|---|---|---|
| Hospitals (40) | Hospital details | hospital_id (PK), name, address, number_of_beds, hospital_type, accreditation_year, emergency_services |
| Doctors (100) | Doctors and where they work | doctor_id (PK), name, address, DOB, hospital_id (FK), specialty_id (FK) |
| Patients (600) | Patients and their doctor | patient_id (PK), name, address, DOB, doctor_id (FK) |
| Specialties | Medical specialties | specialty_id (PK), name |
| Medications (30) | Medication names | med_id (PK), name |
| Prescriptions (500) | Medications prescribed to patients | prescript_id (PK), date, doctor_id (FK), med_id (FK), patient_id (FK) |
| Diseases | Diseases, their specialty and treatment options | disease_id (PK), name, specialty_id (FK), tx_options |
| Treatments | Which medications treat which diseases | treat_id (PK), disease_id (FK), med_id (FK) |
| Appointments | Scheduled appointments | appoint_id (PK), date, time, patient_id (FK), doctor_id (FK) |
| Lab_tests | Types of lab test | test_id (PK), name |
| Lab_results | Lab test results | result_id (PK), date, test_id (FK), result, patient_id (FK), doctor_id (FK) |

PK = primary key (unique ID for each row). FK = foreign key (links to another table).

## Entity Relationship Diagram

A hospital could have zero to multiple doctors and each doctor tends to many patients. These linkages were achieved by the use of foreign keys connecting two or multiple tables via the one-to-one, one-to-many or many-to-many relationships between tables in SQL. Our dataset contains 40 hospitals, 100 doctors, 600 patients, 30 medications and 500 prescriptions dated within the past two years, all generated by AI prompts. 

The Hospital Table has a one-to-one relationship to the Doctor's table on hospital_id as the foreign key. The Doctor's table has a many-to-many relationship having two foreign keys (hospital_id, specialty_id) and also linking to the Patients, Prescriptions and Lab_results tables on doctor_id. The Specialty table has a one-to-many relationship linking to the Disease and Doctors' tables using specialty_id as the foreign key and the Disease table has a many-to-many relationship with the Specialties table and Treatments table. The Patients table has a many-to-many relationship linking to tables (Prescriptions, Lab_results, Appointments tables) on patient_id and foreign key (doctor_id) from the Doctors table. The Prescriptions table has a one-to-many relationship with tables Doctors, Medications and Patients tables. The Medications, Treatments and Lab_results tables all have one to many relationships while the Appointments and Lab_tests tables have one-to-one relationships. 

## SQL Features

The project demonstrates the use of SQL for:

- Database and table creations
- The use of primary and foreign keys
- Data types and constraints
- Inserting and Manipulating data
- Filtering and Updating data records
- Joining one or more tables
- Aggregate functions e.g. COUNT(), AVG()
- Ordering data in ascending or descending order (ASC, DSC)
- Data retrieval using subqueries

## Queries and Functionality

1. Print a list of all doctors from a particular hospital
2. Print a list of all prescriptions for a particular patient, ordered by the prescription date
3. Print a list of all prescriptions that a particular doctor has prescribed
4. Print a table showing all prescriptions ordered by patient name alphabetically
5. Add a new customer to the database, including being registered with one of the
   doctors
6. Modify address details of an existing customer
7. Print a list of all patient names and addresses for patients registered to doctors
   based at one particular hospital - that could be used for posting information mail to
   all of one hospital’s registered patients
8. Print a list of all doctors based at Teaching hospitals which were accredited between
   2015-2024
9. List all patients who may have a particular disease based on which medication they
   have been prescribed
10. List all doctors based at who specialize in a particular disease
11. List all lab results for all patients over the age of 60.
12. Print a list of all appointments for a given patient
13. Print a list of all appointments for a given doctor
14. Print all prescriptions made from a particular hospital ordered alphabetically by the
    name of the medication being prescribed - The output of this SQL query should
    include only these 4 columns: the medication name, the name of doctor who
    prescribed it, the name of the patient, and the name of hospital
15. Print a list of all lab results from all hospitals that were accredited between 2013-
    2020
16. Identify which doctor has made the most prescriptions
17. Print a list of all doctors at the hospital with biggest size (number of beds)
18. A list of all hospital names which were accredited prior to 2015 and do have
    Emergency Service facilities
19. A list of patients registered with doctors who are based at hospital with <400 beds


## Database Setup and How to Use it
