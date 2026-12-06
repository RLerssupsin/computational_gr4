
  <source media="(prefers-color-scheme: dark)" srcset="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
  <img alt="Exeter university logo." src="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
</picture>

# Project Title: hospital_db

---
>The group project part of the Computational_skills module in MSc Health Data Science, University of Exeter

<details>
<summary> Group members </summary>

| No.  | Name                    |    Program                          | Student ID |
|-----:|-------------------------|-------------------------------------|-|
|     1|Hanafi Najeebah          |MSc Health Data Science              |760088245 |
|     2|Jaroenphol Nuttaporn     |MSc Health Data Science              | |
|     3|Rushanai Lerssupsin      |Genomic Medicine (Data Science)      | |
|     4|Salem Farah Salem        |Genomic Medicine (Data Science)      |760058716 |
|     5|Walker Tabitha           |MSc Health Data Science              | |

</details>

## Table of Content
   - Project Title
   - Project Overview
   - Objectives
   - Database Structure
   - Entity Relationship Diagram
   - SQL Features
   - Database Setup and How to use it
   - Queries and Functionality
   - Project Files
## Project Overview

This project entails the development of a relational Hospital Database built in MySQL, an Entity-Relationaship Diagram (ERD), a README page, a GitHub website page and a TeamPortfolio folder all in one public GitHub repository. The database is designed to manage hospital-related data such as maintaining records of hospitals, doctors, patients and all other relevant and confidential information surrounding them. It models hospitals at the top of the database structure linking to other tables including the doctors attending at the hospitals, patients, their disease diagnosis, appointments, lab tests and results, prescriptions and medications. The project also ran SQL queries to investigate table relationships and functionality such as look ups of doctors, patients, prescriptions, appointments and lab results by hospital, doctor name or id, patient name or id or diseases. Example SQL queries that return filters in the database for hospitals by accreditation date, bed count etc and updating data like patients records e.g. adding a patient and changing a patient's address are also included. 

The project aims to demonstrate the use of SQL in designing a structured database, establishing relationships between entities, efficient retrieval process and properly managing healthcare records all in one public repository(computational_gr4) on GitHub.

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
<img width="900" height="500" alt="image" src="https://github.com/user-attachments/assets/b4d78659-ce82-4080-93c7-8487db3041dd" />

\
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


## Database Setup and How to Use it

<details>
<summary> Clone the computational_gr4 repository to the Ubuntu server </summary>

  1. Connect to the Ubuntu server 
     - Open the terminal 
     - Navigate to \
            $ cd absolute/path/to/yourfile.pem 
     - Use the following command to connect: \
            $ ssh -X -I yourfile.pem ubuntu@your.IP.address 
2.	This guide assumes you have Git installed. Otherwise, see the Git website! 
3.	Clone the computational_gr4 repository using the following Git command: 
            $ git clone https://github.com/RLerssupsin/computational_gr4.git 

4. You now have the computational_gr4 repository ready to use to create the hospital_db database.

**Connect to MySQL server**
1.	Assuming you are now on the Ubuntu server, navigate to the computational_gr4 directory using the cd command: \
            $ cd hpdm172/computational_gr4
2.	Turn on local_infile to allow local files to be imported into the hds MySQL server using the following command: \

             $ mysql -u hds -p -e "SET GLOBAL local_infile = ON; SHOW GLOBAL VARIABLES LIKE 'local_infile';"

             Password: hds_msc
  	
   You should see an output similar to the following:
 
  <img width="500" height="200" alt="image" src="https://github.com/user-attachments/assets/7c4fe98e-27a2-4633-b4f4-6026e9f44daa" />
  



3.	Connect to the MySQL server and specify the computational_gr4 directory for loading local data using the following command: \
         $ mysql -u hds -p --local-infile=0 \
  	--load-data-local-dir=/home/ubuntu/hpdm172/computational_gr4

     Password: hds_msc

4.	You should now be connected to the MySQL server and see the mysql> prompt, as shown below:

    <img width="538" height="250" alt="image" src="https://github.com/user-attachments/assets/a210c4e8-1ca3-47bf-ac57-3cd315ab0f0c" />

**Steps to create the database**

1.	Create and select the hospital_db database using the following command:

       SOURCE codes/create_tables/Create_hospital_db.sql;

    You should then see an output similar to the following:


   <img width="468" height="113" alt="image" src="https://github.com/user-attachments/assets/d6197898-d5b8-4025-a231-86e728a8d948" />

   Check whether the database has been created using the following command:

   SHOW DATABASES;

   You should then see hospital_db in the list.

   <img width="184" height="233" alt="image" src="https://github.com/user-attachments/assets/7c2465c6-5013-46e4-a135-4be6a68da2d3" />

2.	Create the Hospitals table

    - Create the Hospitals table and insert 40 hospitals data using the following command: 
          SOURCE codes/create_tables/Hospitals.sql;
    - Check the column data types and view up to 10 rows using the following commands:
    
    ```sql
           DESCRIBE Hospitals; 
           SELECT * FROM Hospitals LIMIT 10;
   ```
3.	Create the Doctors table

    - Create the Doctors table and insert 100 generated names, dates of birth and addresses. Then randomly assign each doctor a hospital_id from the Hospitals table. This allows some hospitals to have no doctors and others to have more than one. \
        SOURCE codes/create_tables/Doctors.sql

    - Check the number of doctors at each hospital using the following command: 
   ```sql
        SELECT ho.name as Hospital_name, COUNT(do.doctor_id) as Number_of_doctors FROM Hospitals as ho 
        LEFT JOIN Doctors as do 
        ON ho.hospital_id = do.hospital_id 
        GROUP BY ho.hospital_id 
        ORDER BY count(do.doctor_id) ASC; 
   ```
4.	Create the Patients table
   
    - Create the Patients table and insert 600 generated names, dates of birth and addresses. Create a procedure that assigns each patient to a doctor with the fewest patients at the time, choosing randomly if several doctors are tied. This keeps the number of patients per doctor roughly equal. The procedure can also be called when a new patient is added. Run the following command. 

      SOURCE codes/create_tables/Patients.sql
      
      **Note:** This code may take a while to run because it assigns a doctor_id to one patient at a time.

    - Check whether each doctor has roughly the same number of patients. 
    ```sql
       SELECT do.name, COUNT(pa.patient_id) as num_patients 
       FROM Doctors as do 
       LEFT JOIN Patients as pa 
       ON do.doctor_id = pa.doctor_id 
       GROUP BY do.doctor_id;
    ```
5.	Create the Medications table
   
    - Create the table and insert 30 medications data using the following command. 
  
         SOURCE codes/create_tables/Medications.sql
      
    - Check the data in the table. 
    ```sql
        Select * from Medications;
     ```
6.	Create the Prescriptions table
   
    - Create the table and insert 500 prescriptions data using the following command. 

        SOURCE codes/create_tables/Prescriptions.sql
      
    - Check the data in the table. 
```sql
       SELECT * FROM Prescriptions 
       ORDER BY RAND() LIMIT 20;
```
7.	Create the Specialties lookup table

    - Create the table and insert 22 specialties data using the following command.

        SOURCE codes/create_tables/Specialties.sql

    - Check the data in the table.
    ```sql
        SELECT * FROM Specialties;
    ```
8.	Create the Diseases table

    - Create the table and insert 60 diseases data, assigning the appropriate specialty_id from the Specialties table.

         SOURCE codes/create_tables/Diseases.sql 

    - Check the data in the table.
    ```sql
         SELECT * FROM Diseases LIMIT 20;
     ```
9.	Link doctors to diseases through their specialties

    - Add a specialty_id column to the Doctors table. Then randomly select 50 doctors and assign each a random specialty_id from the Specialties table.

         SOURCE codes/create_tables/Doctor_specialty_id.sql 
      
      
    - Check which doctors have been assigned a specialty_id.
     ```sql
         SELECT name, specialty_id 
         FROM Doctors 
         WHERE specialty_id IS NOT NULL;
      ```
10.	Create the Treatments junction table

    - Create the Treatments table and populate it with disease_id values from the Diseases table and med_id values from the Medications table. Use    FIND_IN_SET to match each medication name against the comma-separated list in the treatment_guide column of the Diseases table.

        SOURCE codes/create_tables/Treatments.sql
      
    - Check the data in the table.
    ```sql
        SELECT * from Treatments;
    ```
11.	Create the Appointments table

    - Create the table and insert 600 appointments records.

         SOURCE codes/create_tables/Appointments.sql

    - Check the data in the table.
  ```sql
        SELECT * FROM Appointments 
        ORDER BY RAND() 
        LIMIT 20;
  ```
12.	Create the Lab_tests table

    - Create the table and insert 30 lab tests records.

         SOURCE codes/create_tables/Lab_tests.sql

    - Check the data in the table.
    ```sql
        SELECT * FROM Lab_tests;
    ```

13.	Create the Lab_results table

    - Create the table and insert 100 lab results.

         SOURCE codes/create_tables/Lab_results.sql

    - Check the data in the table.
    ```sql
         SELECT * FROM Lab_results 
         ORDER BY RAND() 
         LIMIT 20;
      ```
**Congratulations! You’ve created the hospital_db database.**

 
   Now let’s check which tables we have.
   
   ```sql
      SHOW TABLES;
   ```
 
  You should see the following output.

   <img width="580" height="250" alt="image" src="https://github.com/user-attachments/assets/418a1509-d2a2-41c1-86cb-1de7dbd54c3a" />

  
  Then check which stored procedures are available to call.
   ```sql

     SHOW PROCEDURE STATUS WHERE Db = DATABASE();
   ```
 
  You should see one stored procedure named selecting_doctor.

   <img width="468" height="220" alt="image" src="https://github.com/user-attachments/assets/60dfb934-67be-48b0-88d5-51abb4152dd3" /> 


</details>

**Let’s test how the tables work with a variety of SQL queries!**
 

## Queries and Functionality

<details>
<summary> Print a list of all doctors from a particular hospital </summary>

```sql
   SELECT do.doctor_id, do.name as Doctor_name, ho.name as Hospital_name 
       FROM Doctors as do 
       INNER JOIN Hospitals as ho 
       ON do.hospital_id = ho.hospital_id 
       WHERE do.hospital_id = 4; 
```

</details>

<details>
<summary> Print a list of all prescriptions for a particular patient, ordered by the prescription date </summary>

```sql
   SELECT pr.prescript_id, pa.patient_id, pa.name, pr.date as prescribed_date 
        FROM Prescriptions as pr 
        LEFT JOIN Patients as pa 
        ON pr.patient_id = pa.patient_id 
        WHERE pa.patient_id = 141 
        ORDER BY date 
        ASC;
  ```      
</details>

<details>
<summary> Print a list of all prescriptions that a particular doctor has prescribed </summary> 

```sql
   SELECT pr.prescript_id, do.doctor_id, do.name as Doctor_name 
       FROM Prescriptions as pr 
       LEFT JOIN Doctors as do 
       ON pr.doctor_id = do.doctor_id 
       WHERE do.doctor_id = 25;
```
</details>

<details>

  <summary> Print a table showing all prescriptions ordered by patient name alphabetically </summary>

```sql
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
```   
</details>

<details>
<summary> Add a new customer to the database, including being registered with one of the
   doctors </summary>

```sql
   INSERT INTO Patients (name, DOB, address) 
   SELECT  'Oliver Bennett', 
        '1987-09-16', 
        '24 Willowmere Lane, Exeter' 
        ; 
Call selecting_doctor();       

-- Checking if the patient has been added 
   SELECT * FROM Patients WHERE `name` = 'Oliver Bennett';
```
  </details>
  
<details>
 <summary> Modify address details of an existing customer </summary>

```sql
   UPDATE Patients 
   SET address = '24 Willowmere Lane, Exeter' 
   WHERE patient_id = 10; 

-- Checking weather the patient's address has been updated 
   SELECT `name`, `address` FROM Patients WHERE Patient_id = 10;
```
</details>

<details>
<summary> Print a list of all patient names and addresses for patients registered to doctors
   based at one particular hospital - that could be used for posting information mail to
   all of one hospital’s registered patients </summary>

```sql
   SELECT pa.patient_id as Patient_ID, pa.name as Patient_name, pa.address as Patient_address, 
    do.name as Registered_doctor , ho.name as Hospital_based from Patients as pa 
   LEFT JOIN Doctors as do 
   ON pa.doctor_id = do.doctor_id 
   LEFT JOIN Hospitals as ho 
   ON do.hospital_id = ho.hospital_id  
   WHERE do.hospital_id = 20;
```

</details>

<details>
<summary> Print a list of all doctors based at Teaching hospitals which were accredited between
   2015-2024 </summary>

```sql
   SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, ho.name as Hospital,  ho.hospital_type as Hospital_type, ho.accreditation_year as    Accreditation_year 
   FROM Doctors as do 
   LEFT JOIN Hospitals as ho 
   ON do.hospital_id = ho.hospital_id 
   WHERE ho.hospital_type = 'Teaching' 
   AND ho.accreditation_year BETWEEN 2015 AND 2024;
 ```
</details>

<details>
<summary> List all patients who may have a particular disease based on which medication they
   have been prescribed </summary>

```sql
   SELECT pa.patient_id as Patirnt_ID, pa.name as Patient_name, di.name as Disease, me.name as Medication FROM Patients as pa \
   INNER JOIN Prescriptions as pr 
   ON pa.patient_id = pr.patient_id 
   LEFT JOIN Treatments as tr 
   ON pr.med_id = tr.med_id 
   LEFT JOIN Medications as me 
   ON tr.med_id = me.med_id 
   LEFT JOIN Diseases as di 
   ON tr.disease_id = di.disease_id 
   WHERE me.name = 'Cetirizine';
```
</details>

<details>
<summary> List all doctors based at who specialize in a particular disease </summary>

```sql
   SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, sp.name as Specialty, di.name as Disease from Doctors as do 
   INNER JOIN Diseases as di 
   ON do.specialty_id = di.specialty_id 
   LEFT JOIN Specialties as sp 
   ON do.specialty_id = sp.specialty_id 
   WHERE di.name = 'Type 2 diabetes mellitus';
```
</details>

<details>
<summary> List all lab results for all patients over the age of 60 </summary>

```sql
   SELECT re.result_id as Lab_result_ID, pa.name as Patient_name, TIMESTAMPDIFF(YEAR, pa.DOB, CURDATE()) AS Age,
    te.test_name as Test_name, re.result as Result, re.date as Reported_date 
   FROM Lab_results as re 
   INNER JOIN Patients as pa 
   ON re.patient_id = pa.patient_id 
   LEFT JOIN Lab_tests as te 
   ON re.test_id = te.test_id 
   WHERE TIMESTAMPDIFF(YEAR, pa.DOB, CURDATE()) > 60;
```
</details>

<details>
<summary> Print a list of all appointments for a given patient </summary>

```sql
   SELECT ap.appoint_id as Appointment_ID, pa.name as Patient_name, ap.date as Appointment_date,
    ap.time as Appointment_time 
   FROM Appointments as ap 
   INNER JOIN Patients as pa 
   ON ap.patient_id = pa.patient_id 
   WHERE pa.patient_id = 10;
```
</details>

<details>
<summary> Print a list of all appointments for a given doctor </summary> 

```sql
   SELECT ap.appoint_id as Appointment_ID, do.name as Doctor_name, ap.date as Appointment_date,
    ap.time as Appointment_time 
   FROM Appointments as ap 
   INNER JOIN Doctors as do 
   ON ap.doctor_id = do.doctor_id 
   WHERE do.doctor_id = 20;
```
</details>

<details>
<summary> Print all prescriptions made from a particular hospital ordered alphabetically by the
    name of the medication being prescribed - The output of this SQL query should
    include only these 4 columns: the medication name, the name of doctor who
    prescribed it, the name of the patient, and the name of hospital </summary>

```sql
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
```
</details>

<details>
<summary> Print a list of all lab results from all hospitals that were accredited between 2013-
    2020 </summary>

```sql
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
```
</details>

<details>
<summary> Identify which doctor has made the most prescriptions </summary>

```sql
   SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, count(pr.prescript_id) as Number_of_prescriptions 
   FROM Prescriptions as pr 
   LEFT JOIN Doctors as do 
   ON pr.doctor_id = do.doctor_id 
   GROUP BY pr.doctor_id 
   ORDER BY count(pr.prescript_id) DESC 
   LIMIT 1;
```
</details>

<details>
<summary> Print a list of all doctors at the hospital with biggest size (number of beds) </summary>

```sql
   SELECT do.doctor_id as Doctor_ID, do.name as Doctor_name, ho.name as Hospital, ho.number_of_beds as number_of_beds 
   FROM Doctors as do 
   INNER JOIN Hospitals as ho 
   ON do.hospital_id = ho.hospital_id 
   WHERE ho.number_of_beds = (SELECT max(number_of_beds) from Hospitals);
```
</details>

<details>
<summary> A list of all hospital names which were accredited prior to 2015 and do have
    Emergency Service facilities </summary>

```sql
   SELECT hospital_id as Hospital_ID, `name` as Hospital_name, accreditation_year as Accreditation_year,
    emergency_services as Emergency_service 
   FROM Hospitals 
   WHERE accreditation_year < 2015 AND emergency_services = TRUE;
```
</details>

<details>
<summary> A list of patients registered with doctors who are based at hospital with <400 beds </summary>

```sql
   SELECT pa.patient_id as Patient_ID, pa.name as Patient_name, do.name as Doctor_name, ho.name as Hospital,
    ho.number_of_beds as Number_of_beds 
   FROM Patients as pa 
   INNER JOIN Doctors as do 
   ON pa.doctor_id = do.doctor_id 
   LEFT JOIN Hospitals as ho 
   ON do.hospital_id = ho.hospital_id 
   WHERE ho.number_of_beds < 400;
```
</details>

## Project Files
<img width="500" height="1000" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/main/project_plan/github_folder_tree/github_folder_tree.png?raw=true" />

\
The computational_gr4 repository has four folders and two files containing different parts of the project. The folder "codes" contains the individual SQL scripts create_tables) written by different group members for creating the database, defining tables and data insertion. The raw_data file holds the data generated for the appointments, diseases, prescriptions and lab_results table. The database folder holds the SQL script with all the codes used in building the database and the tables present within. The project plan folder contains five separate subfolders: the ERD, the flowchart, the GitHub folder tree, task division flow and the version control flow. The flowchart folder also holds four flowchart diagrams.The Github folder tree holds a diagram that shows the full structure of the project's public repository. The task division folder contains the diagram showing how tasks were split between the team and which team member undertook a specific task. The version control folder shows what parts of the project were carried out on the GitHub Web Interface and the parts done on Terminal. The sql_queries folder contains sql scripts with the codes to run the query tasks required by the project. The README file is also present on the repository providing a detailed explanation of the project tasks and the html file holds the code used to design the GitHub webpage. 



