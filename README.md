<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
  <img alt="Exeter university logo." src="https://www.exeter.ac.uk/v8media/recruitmentsites/images/homepage/uoe-logo.svg">
</picture>

# Project Title: hospital_db

---
>This group project is part of the Computational Skills for Health and Life Sciences module on the MSc Health Data Science programme at the University of Exeter.

<details open>
<summary><h2> Group members</h2></summary>

| No.  | Name                    |    Program                          | Student ID |
|-----:|-------------------------|-------------------------------------|-|
|     1|Hanafi Najeebah          |MSc Health Data Science              |760088245 |
|     2|Jaroenphol Nuttaporn     |MSc Health Data Science              |760025451
|     3|Rushanai Lerssupsin      |Genomic Medicine (Data Science)      |720096903 |
|     4|Farah Salem              |Genomic Medicine (Data Science)      |760058716 |
|     5|Walker Tabitha           |MSc Health Data Science              |730009384 |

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

[**View the project website**](https://rlerssupsin.github.io/computational_gr4/)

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

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/project_plan/ERD/ERD_dark.png?raw=true">
  <source media="(prefers-color-scheme: light)" srcset="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/project_plan/ERD/ERD.png?raw=true">
  <img width="1000" alt="Entity Relationship Diagram" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/project_plan/ERD/ERD.png?raw=true">
</picture>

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

### 👩🏻‍💻 hospital_db Setup Instructions 👨🏻‍💻
<details>
<summary> For <strong><ins>Ubuntu Server</ins></strong> and the <strong><ins>hds</ins></strong> MySQL Account </summary>
 
\
**Clone the computational_gr4 repository to the ubuntu server**
1. Connect to the Ubuntu server 
     - Open the terminal 
     - Navigate to
       ```bash
             cd absolute/path/to/yourfile.pem
       ```
     - Use the following command to connect:
       ```bash
             ssh -X -i yourfile.pem ubuntu@your.IP.address
       ```
2.	This guide assumes you have Git installed. Otherwise, see [the Git website!](https://git-scm.com/about) 
3.	Clone the computational_gr4 repository using the following Git command:
       ```bash 
             git clone https://github.com/RLerssupsin/computational_gr4.git
       ```
4. You now have the computational_gr4 repository ready to use to create the hospital_db database.

**Connect to MySQL server**
1.	Assuming you are now on the Ubuntu server, navigate to the computational_gr4 directory using the cd command:
       ```bash
             cd hpdm172/computational_gr4
       ```
2.	Turn on local_infile to allow local files to be imported into the hds MySQL server using the following command:
       ```bash
             mysql -u hds -p -e "SET GLOBAL local_infile = ON; SHOW GLOBAL VARIABLES LIKE 'local_infile';"
       ```
             Password: hds_msc
  	
   You should see an output similar to the following:
 
  <img width="200" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture1.png?raw=true" />



3.	Connect to the MySQL server and specify the computational_gr4 directory for loading local data using the following command:
       ```bash
             mysql -u hds -p --local-infile=0 \
  	--load-data-local-dir=/home/ubuntu/hpdm172/computational_gr4
       ```
             Password: hds_msc

4.	You should now be connected to the MySQL server and see the mysql> prompt, as shown below:

    <img width="650" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture2.png?raw=true" />

**Steps to create the database**

1.	Create and select the hospital_db database using the following command:
    
          SOURCE codes/create_tables/Create_hospital_db.sql;
    
You should then see an output similar to the following:

   <img width="500" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture3.png?raw=true" />
   
   Check whether the database has been created using the following command:
    
          SHOW DATABASES;
    
   You should then see hospital_db in the list.

   <img width="220" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture4.png?raw=true" />
   
   To use hospital_db using following command:
   
          USE hospital_db;
    
2.	Create the Hospitals table

    - Create the Hospitals table and insert 40 hospitals data using the following command:
    ```sql
          SOURCE codes/create_tables/Hospitals.sql;
    ```
    - Check the column data types and view up to 10 rows using the following commands:    
    ```sql
          DESCRIBE Hospitals;
    ```
    or
  	```sql
          SELECT * FROM Hospitals LIMIT 10;
     ```
4.	Create the Doctors table

    - Create the Doctors table and insert 100 generated names, dates of birth and addresses. Then randomly assign each doctor a hospital_id from the Hospitals table. This allows some hospitals to have no doctors and others to have more than one.
    ```sql
          SOURCE codes/create_tables/Doctors.sql
    ```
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
    ```sql
          SOURCE codes/create_tables/Patients.sql
    ```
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
    ```sql
          SOURCE codes/create_tables/Medications.sql
    ```  
    - Check the data in the table. 
    ```sql
          SELECT * FROM Medications;
    ```
6.	Create the Prescriptions table
   
    - Create the table and insert 500 prescriptions data using the following command. 
    ```sql
          SOURCE codes/create_tables/Prescriptions.sql
    ```  
    - Check the data in the table. 
    ```sql
          SELECT * FROM Prescriptions 
          ORDER BY RAND() LIMIT 20;
    ```
7.	Create the Specialties lookup table

    - Create the table and insert 22 specialties data using the following command.
    ```sql
          SOURCE codes/create_tables/Specialties.sql
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Specialties;
    ```
8.	Create the Diseases table

    - Create the table and insert 60 diseases data, assigning the appropriate specialty_id from the Specialties table.
    ```sql
          SOURCE codes/create_tables/Diseases.sql 
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Diseases LIMIT 20;
     ```
9.	Link doctors to diseases through their specialties

    - Add a specialty_id column to the Doctors table. Then randomly select 50 doctors and assign each a random specialty_id from the Specialties table.
    ```sql  
          SOURCE codes/create_tables/Doctor_specialty_id.sql 
    ```        
    - Check which doctors have been assigned a specialty_id.
    ```sql
          SELECT name, specialty_id 
          FROM Doctors 
          WHERE specialty_id IS NOT NULL;
    ```
10.	Create the Treatments junction table

    - Create the Treatments table and populate it with disease_id values from the Diseases table and med_id values from the Medications table. Use    FIND_IN_SET to match each medication name against the comma-separated list in the treatment_guide column of the Diseases table.
    ```sql
          SOURCE codes/create_tables/Treatments.sql
    ```      
    - Check the data in the table.
    ```sql
          SELECT * from Treatments;
    ```
11.	Create the Appointments table

    - Create the table and insert 600 appointments records.
    ```sql
          SOURCE codes/create_tables/Appointments.sql
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Appointments 
          ORDER BY RAND() 
          LIMIT 20;
    ```
12.	Create the Lab_tests table

    - Create the table and insert 30 lab tests records.
    ```sql
          SOURCE codes/create_tables/Lab_tests.sql
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Lab_tests;
    ```

13.	Create the Lab_results table

    - Create the table and insert 100 lab results.
    ```sql
          SOURCE codes/create_tables/Lab_results.sql
    ```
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

   <img width="210" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture5.png?raw=true" />
  
  Then check which stored procedures are available to call.
   ```sql
         SHOW PROCEDURE STATUS WHERE Db = DATABASE();
   ```
 
  You should see one stored procedure named selecting_doctor.

   <img width="660" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture6.png?raw=true" />

**Let’s test how the tables work with a variety of SQL queries!**

</details>

<!--
Database setup instruction for local machine!--------------------------------------------------------------------------------------------------
Database setup instruction for local machine!--------------------------------------------------------------------------------------------------
Database setup instruction for local machine!--------------------------------------------------------------------------------------------------
Database setup instruction for local machine!--------------------------------------------------------------------------------------------------
Database setup instruction for local machine!--------------------------------------------------------------------------------------------------
Database setup instruction for local machine!--------------------------------------------------------------------------------------------------
Database setup instruction for local machine!--------------------------------------------------------------------------------------------------
-->

<details>
<summary> For <strong><ins>Local machine</ins></strong> and the <strong><ins>root</ins></strong> or any other MySQL Account </summary>
 
\
**Clone the computational_gr4 repository to your Local machine**
1.  Open Terminal, then navigate to the directory where you want to clone the repository:
      ```bash
             cd /absolute/path/on/your/Mac
      ```
2.	This guide assumes you have Git installed. Otherwise, see [the Git website!](https://git-scm.com/about) 
3.	Clone the computational_gr4 repository using the following Git command:
       ```bash 
             git clone https://github.com/RLerssupsin/computational_gr4.git
       ```
4. You now have the computational_gr4 repository ready to use to create the hospital_db database.

**Connect to MySQL server**
1.	Navigate to the computational_gr4 directory using the cd command:
       ```bash
             cd /absolute/path/on/your/Mac/computational_gr4
       ```
2.	Turn on local_infile to allow local files to be imported into the hds MySQL server using the following command:
       ```bash
             mysql -u root -p -e "SET GLOBAL local_infile = ON; SHOW GLOBAL VARIABLES LIKE 'local_infile';"
       ```
       **Note:** If you’re using another MySQL account, replace root with your MySQL username and enter your account’s password
  	
             Password:
      
   You should see an output similar to the following:
 
   <img width="200" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture1.png?raw=true" />



3.	Assuming you are in the computational_gr4 directory on the terminal, then connect to the MySQL server:
       ```bash
             mysql -u root -p --local-infile=1
       ```
       **Note:** If you’re using another MySQL account, replace root with your MySQL username and enter your account’s password
  	
             Password:
  	

5.	You should now be connected to the MySQL server and see the mysql> prompt, as shown below:

    <img width="650" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture2.png?raw=true" />

**Steps to create the database**

1.	Create and select the hospital_db database using the following command:
    
          SOURCE codes/create_tables/Create_hospital_db.sql;
    
You should then see an output similar to the following:

   <img width="500" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture3.png?raw=true" />

   Check whether the database has been created using the following command:
  
          SHOW DATABASES;
  
   You should then see hospital_db in the list.

   <img width="220" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture4.png?raw=true" />
   
   To use hospital_db using following command:
   
          USE hospital_db;

2.	Create the Hospitals table

    - Create the Hospitals table and insert 40 hospitals data using the following command:
    ```sql
          SOURCE codes/create_tables/Hospitals.sql;
    ```
    - Check the column data types and view up to 10 rows using the following commands:    
    ```sql
          DESCRIBE Hospitals;
    ```
    or
  	```sql
          SELECT * FROM Hospitals LIMIT 10;
     ```
4.	Create the Doctors table

    - Create the Doctors table and insert 100 generated names, dates of birth and addresses. Then randomly assign each doctor a hospital_id from the Hospitals table. This allows some hospitals to have no doctors and others to have more than one.
    ```sql
          SOURCE codes/create_tables/Doctors.sql
    ```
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
    ```sql
          SOURCE codes/create_tables/Patients.sql
    ```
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
    ```sql
          SOURCE codes/create_tables/Medications.sql
    ```  
    - Check the data in the table. 
    ```sql
          SELECT * FROM Medications;
    ```
6.	Create the Prescriptions table
   
    - Create the table and insert 500 prescriptions data using the following command. 
    ```sql
          SOURCE codes/create_tables/Prescriptions.sql
    ```  
    - Check the data in the table. 
    ```sql
          SELECT * FROM Prescriptions 
          ORDER BY RAND() LIMIT 20;
    ```
7.	Create the Specialties lookup table

    - Create the table and insert 22 specialties data using the following command.
    ```sql
          SOURCE codes/create_tables/Specialties.sql
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Specialties;
    ```
8.	Create the Diseases table

    - Create the table and insert 60 diseases data, assigning the appropriate specialty_id from the Specialties table.
    ```sql
          SOURCE codes/create_tables/Diseases.sql 
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Diseases LIMIT 20;
     ```
9.	Link doctors to diseases through their specialties

    - Add a specialty_id column to the Doctors table. Then randomly select 50 doctors and assign each a random specialty_id from the Specialties table.
    ```sql  
          SOURCE codes/create_tables/Doctor_specialty_id.sql 
    ```        
    - Check which doctors have been assigned a specialty_id.
    ```sql
          SELECT name, specialty_id 
          FROM Doctors 
          WHERE specialty_id IS NOT NULL;
    ```
10.	Create the Treatments junction table

    - Create the Treatments table and populate it with disease_id values from the Diseases table and med_id values from the Medications table. Use    FIND_IN_SET to match each medication name against the comma-separated list in the treatment_guide column of the Diseases table.
    ```sql
          SOURCE codes/create_tables/Treatments.sql
    ```      
    - Check the data in the table.
    ```sql
          SELECT * from Treatments;
    ```
11.	Create the Appointments table

    - Create the table and insert 600 appointments records.
    ```sql
          SOURCE codes/create_tables/Appointments.sql
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Appointments 
          ORDER BY RAND() 
          LIMIT 20;
    ```
12.	Create the Lab_tests table

    - Create the table and insert 30 lab tests records.
    ```sql
          SOURCE codes/create_tables/Lab_tests.sql
    ```
    - Check the data in the table.
    ```sql
          SELECT * FROM Lab_tests;
    ```

13.	Create the Lab_results table

    - Create the table and insert 100 lab results.
    ```sql
          SOURCE codes/create_tables/Lab_results.sql
    ```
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

   <img width="210" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture5.png?raw=true" />

  
  Then check which stored procedures are available to call.
   ```sql
         SHOW PROCEDURE STATUS WHERE Db = DATABASE();
   ```
 
  You should see one stored procedure named selecting_doctor.


   <img width="660" alt="image" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/images/Picture6.png?raw=true" />
   
\
**Let’s test how the tables work with a variety of SQL queries!**

</details>

<!--
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
SQL queries!-------------------------------------------------------------------------------------------------------------------------------
-->

## Queries and Functionality

<details open>
<summary>Table aliases used in the queries</summary>

| Aliases| Tables |
|------|----------|
|hosp | Hospitals |
|doc | Doctors |
|pt | Patients |
|med | Medications |
|pres | Prescriptions |
|	spec | Specialties |
|	dis |Diseases |
|appt | Appointments|
|trt |Treatments |
|lt |Lab_tests |
|lr |Lab_results |

</details>

<details>
<summary> Print a list of all doctors from a hospital_id 4 </summary>

```sql
       SELECT doc.doctor_id, doc.name as doctor_name, hosp.hospital_id, hosp.name as hospital_name
       FROM Doctors as doc
       INNER JOIN Hospitals as hosp
       ON doc.hospital_id = hosp.hospital_id
       WHERE doc.hospital_id = 4;
```

</details>

<details>
<summary> Print a list of all prescriptions for a patient_id 141, ordered by the prescription date </summary>

```sql
        SELECT pres.prescript_id, pt.patient_id, pt.name as patient_name, pres.date as prescribed_date
        FROM Prescriptions as pres
        LEFT JOIN Patients as pt
        ON pres.patient_id = pt.patient_id
        WHERE pt.patient_id = 141
        ORDER BY date
        ASC;
  ```      
</details>

<details>
<summary> Print a list of all prescriptions that a doctor_id 25 has prescribed </summary> 

```sql
       SELECT pres.prescript_id, doc.doctor_id, doc.name as doctor_name
       FROM Prescriptions as pres
       LEFT JOIN Doctors as doc
       ON pres.doctor_id = doc.doctor_id
       WHERE doc.doctor_id = 25;
```
</details>

<details>

  <summary> Print a table showing all prescriptions ordered by patient name alphabetically </summary>

```sql
      SELECT pt.name as patient_name, pres.prescript_id as prescription_id, med.name as medication,
          pres.date as prescribed_date, doc.name as doctor_name 
      FROM Prescriptions as pres
      LEFT JOIN Patients as pt
      ON pt.patient_id = pres.patient_id 
      LEFT JOIN Medications as med
      ON pres.med_id = med.med_id
      LEFT JOIN Doctors as doc
      ON pres.doctor_id = doc.doctor_id
      ORDER BY pt.name
      ASC;
```   
</details>

<details>
<summary> Adding new patient Oliver Bennett into patients table </summary>

```sql
      INSERT INTO Patients (name, DOB, address)
      SELECT  'Oliver Bennett',
              '1987-09-16',
              '24 Willowmere Lane, Exeter, EX4 7DP';
      Call selecting_doctor();
```        
Checking weather the patient has been added
```
      SELECT * FROM Patients WHERE `name` = 'Oliver Bennett';
```
  </details>
  
<details>
 <summary> Modify address of patient_id 10 to 47 Willowmere Close, Exeter, EX4 7XZ </summary>

```sql
      UPDATE Patients
      SET address = '47 Willowmere Close, Exeter, EX4 7XZ'
      WHERE patient_id = 10;
```
Checking weather the patient's address has been updated
```
      SELECT `name`, `address` FROM Patients WHERE Patient_id = 10;
```
</details>

<details>
<summary> Print list of all patients's posting information mail registered to doctors based at hospital_id 20 </summary>

```sql
      SELECT pt.patient_id, pt.name as patient_name, pt.address as patient_address, 
          doc.name as registered_doctor ,hosp.hospital_id, hosp.name as hospital_based 
      FROM Patients as pt 
      LEFT JOIN Doctors as doc
      ON pt.doctor_id = doc.doctor_id
      LEFT JOIN Hospitals as hosp
      ON doc.hospital_id = hosp.hospital_id 
      WHERE doc.hospital_id = 20;
```

</details>

<details>
<summary> Print a list of all doctors based at Teaching hospitals which were accredited between
   2015-2024 </summary>

```sql
      SELECT doc.doctor_id, doc.name as doctor_name, hosp.name as hospital_name, 
          hosp.hospital_type, hosp.accreditation_year
      FROM Doctors as doc
      LEFT JOIN Hospitals as hosp
      ON doc.hospital_id = hosp.hospital_id
      WHERE hosp.hospital_type = 'Teaching' 
      AND hosp.accreditation_year BETWEEN 2015 AND 2024;
 ```
</details>

<details>
<summary> List all patients who may have a particular disease based on they have been prescribed 'Cetirizine' </summary>

```sql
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
```
</details>

<details>
<summary> List all doctors based at who specialize in Acute otitis media </summary>

```sql
      SELECT doc.doctor_id, doc.name as doctor_name, spec.name as specialty, dis.name as disease 
      FROM Doctors as doc
      INNER JOIN Diseases as dis
      ON doc.specialty_id = dis.specialty_id
      LEFT JOIN Specialties as spec
      ON doc.specialty_id = spec.specialty_id
      WHERE dis.name = 'Acute otitis media';
```
</details>

<details>
<summary> List all lab results for all patients over the age of 60 </summary>

```sql
      SELECT lr.result_id as lab_result_id, pt.name as patient_name, TIMESTAMPDIFF(YEAR, pt.DOB, CURDATE()) AS age,
          lt.test_name as test_name, lr.result as lab_result, lr.date as reported_date
      FROM Lab_results as lr
      INNER JOIN Patients as pt
      ON lr.patient_id = pt.patient_id
      LEFT JOIN Lab_tests as lt
      ON lr.test_id = lt.test_id
      WHERE TIMESTAMPDIFF(YEAR, pt.DOB, CURDATE()) > 60;
```
</details>

<details>
<summary> Print a list of all appointments for a patient_id 10 </summary>

```sql
      SELECT appt.appoint_id as appointment_id, pt.name as patient_name, appt.date as appointment_date,
          appt.time as appointment_time
      FROM Appointments as appt
      INNER JOIN Patients as pt
      ON appt.patient_id = pt.patient_id
      WHERE pt.patient_id = 10;
```
</details>

<details>
<summary> Print a list of all appointments for a docotr_id 20 </summary> 

```sql
      SELECT appt.appoint_id as appointment_id, doc.name as doctor_name, appt.date as appointment_date,
          appt.time as appointment_time
      FROM Appointments as appt
      INNER JOIN Doctors as doc
      ON appt.doctor_id = doc.doctor_id
      WHERE doc.doctor_id = 20;
```
</details>

<details>
<summary> Print all prescriptions made from a hospital_id 20 ordered alphabetically by the
    name of the medication being prescribed - The output of this SQL query will
    include 4 columns: medication_name, prescribed_doctor, patient_name, hospital_name </summary>

```sql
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
```
</details>

<details>
<summary> Print a list of all lab results from all hospitals that were accredited between 2013-
    2020 </summary>

```sql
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
```
</details>

<details>
<summary> Identify which doctor has made the most prescriptions </summary>

```sql
      SELECT doc.doctor_id, doc.name as doctor_name, count(pres.prescript_id) as number_of_prescriptions
      FROM Prescriptions as pres
      LEFT JOIN Doctors as doc
      ON pres.doctor_id = doc.doctor_id
      GROUP BY pres.doctor_id
      ORDER BY count(pres.prescript_id) DESC
      LIMIT 1;
```
</details>

<details>
<summary> Print a list of all doctors at the hospital with biggest size (number of beds) </summary>

```sql
      SELECT doc.doctor_id, doc.name as doctor_name, hosp.name as hospital, hosp.number_of_beds
      FROM Doctors as doc
      INNER JOIN Hospitals as hosp
      ON doc.hospital_id = hosp.hospital_id
      WHERE hosp.number_of_beds = (SELECT max(number_of_beds) from Hospitals);
```
</details>

<details>
<summary> A list of all hospital names which were accredited prior to 2015 and do have
    Emergency Service facilities </summary>

```sql
      SELECT name as hospital_name, accreditation_year,
          emergency_services 
      FROM Hospitals
      WHERE accreditation_year < 2015 AND emergency_services = TRUE;
```
</details>

<details>
<summary> A list of patients registered with doctors who are based at hospital with <400 beds </summary>

```sql
      SELECT pt.patient_id, pt.name as patient_name, doc.name as doctor_name, hosp.name as hospital,
          hosp.number_of_beds
      FROM Patients as pt
      INNER JOIN Doctors as doc
      ON pt.doctor_id = doc.doctor_id
      LEFT JOIN Hospitals as hosp
      ON doc.hospital_id = hosp.hospital_id
      WHERE hosp.number_of_beds < 400;
```
</details>

## Project Files

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/RLerssupsin/computational_gr4/refs/heads/RLerssupsin/project_plan/github_folder_tree/github_folder_tree_dark.png">
  <source media="(prefers-color-scheme: light)" srcset="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/project_plan/github_folder_tree/github_folder_tree.png?raw=true">
  <img width="500" alt="GitHub folders tree" src="https://github.com/RLerssupsin/computational_gr4/blob/RLerssupsin/project_plan/github_folder_tree/github_folder_tree.png?raw=true">
</picture>

\
The computational_gr4 repository has four folders and two files containing different parts of the project. The folder "codes" contains the individual SQL scripts create_tables) written by different group members for creating the database, defining tables and data insertion. The raw_data file holds the data generated for the appointments, diseases, prescriptions and lab_results table. The database folder holds the SQL script with all the codes used in building the database and the tables present within. The project plan folder contains five separate subfolders: the ERD, the flowchart, the GitHub folder tree, task division flow and the version control flow. The flowchart folder also holds four flowchart diagrams.The Github folder tree holds a diagram that shows the full structure of the project's public repository. The task division folder contains the diagram showing how tasks were split between the team and which team member undertook a specific task. The version control folder shows what parts of the project were carried out on the GitHub Web Interface and the parts done on Terminal. The sql_queries folder contains sql scripts with the codes to run the query tasks required by the project. The README file is also present on the repository providing a detailed explanation of the project tasks and the html file holds the code used to design the GitHub webpage. 



