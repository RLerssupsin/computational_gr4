-- 1. Create Doctors table

-- 2. Insert 100 generated doctor’s names, DOB and addresse.  

-- 3. Randomly assign each doctor a hospital_id from the Hospitals table. 
-- This allows some hospitals to have no doctors and others to have more than one.
USE hospital_db;

CREATE TABLE Doctors (
  doctor_id   INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(100) NULL,
  DOB         DATE NULL,
  address     VARCHAR(200)NULL,
  hospital_id INT UNSIGNED NULL
  FOREIGN KEY (hospital_id)
        REFERENCES Hospitals (hospital_id);
);

INSERT INTO Doctors (name, DOB, address) VALUES
('Dr Amelia Hughes', '1974-03-12', '14 Elm Grove, Bristol, BS6 5LT'),
('Dr Rajesh Patel', '1968-11-04', '27 Belgrave Road, Leicester, LE4 6AR'),
('Dr Siobhan O''Connor', '1981-07-22', '8 Clifton Terrace, Liverpool, L17 8XY'),
('Dr James Whitaker', '1962-02-15', '45 Oakwood Avenue, Leeds, LS8 2PH'),
('Dr Aisha Rahman', '1986-09-30', '112 Green Street, London, E7 8LH'),
('Dr Thomas Llewellyn', '1959-05-18', '3 Heol y Coed, Cardiff, CF14 6HU'),
('Dr Priya Sharma', '1979-12-01', '19 Wilmslow Road, Manchester, M14 5TQ'),
('Dr Callum MacLeod', '1984-04-09', '22 Marchmont Road, Edinburgh, EH9 1HZ'),
('Dr Chinedu Okafor', '1977-08-26', '56 Peckham Rye, London, SE15 4JR'),
('Dr Hannah Goldberg', '1990-01-14', '7 Bury Old Road, Salford, M7 4QX'),
('Dr Mohammed Hussain', '1971-06-03', '88 Lumb Lane, Bradford, BD8 7RS'),
('Dr Eleanor Fitzgerald', '1965-10-27', '31 Lansdown Crescent, Bath, BA1 5EX'),
('Dr Wei Zhang', '1983-03-19', '15 Mill Road, Cambridge, CB1 2AZ'),
('Dr Oliver Bennett', '1988-07-07', '64 Ecclesall Road, Sheffield, S11 8PA'),
('Dr Fatima Begum', '1980-11-21', '23 Ladypool Road, Birmingham, B12 8JX'),
('Dr Patrick Doherty', '1963-01-30', '9 Malone Avenue, Belfast, BT9 6EN'),
('Dr Grace Adeyemi', '1985-05-12', '41 Tulse Hill, London, SW2 2TJ'),
('Dr William Thornton', '1958-09-08', '2 The Close, Durham, DH1 3RW'),
('Dr Ananya Iyer', '1991-02-25', '76 Cowley Road, Oxford, OX4 1JB'),
('Dr Rhys Morgan', '1975-08-17', '18 Walter Road, Swansea, SA1 5NF'),
('Dr Sophie Clarke', '1987-12-09', '50 Heaton Park Road, Newcastle upon Tyne, NE6 5NP'),
('Dr Imran Malik', '1972-04-02', '34 Stockport Road, Manchester, M19 3AB'),
('Dr Fiona Campbell', '1966-06-19', '11 Byres Road, Glasgow, G12 8TD'),
('Dr Kwame Mensah', '1982-10-11', '29 Lozells Road, Birmingham, B19 2TP'),
('Dr Charlotte Davies', '1978-03-28', '5 Pen-y-Lan Road, Cardiff, CF23 5HZ'),
('Dr Arjun Mehta', '1969-07-15', '102 Ealing Road, Wembley, HA0 4TL'),
('Dr Niamh Kelly', '1989-11-03', '17 Ormeau Road, Belfast, BT7 1SH'),
('Dr Benjamin Cohen', '1961-01-24', '6 Hendon Lane, London, N3 1TR'),
('Dr Zainab Ali', '1992-09-05', '38 Spring Bank, Hull, HU3 1AD'),
('Dr George Ashworth', '1973-05-31', '13 Victoria Road, Harrogate, HG1 1JD'),
('Dr Mei Ling Wong', '1984-08-14', '21 Nelson Street, Liverpool, L1 5DN'),
('Dr Daniel Evans', '1970-02-06', '47 Abbey Foregate, Shrewsbury, SY2 6BH'),
('Dr Olivia Murphy', '1986-04-23', '25 Mansfield Road, Nottingham, NG5 2BT'),
('Dr Tariq Siddiqui', '1964-12-17', '60 Highfield Road, Blackburn, BB2 3DB'),
('Dr Isla Robertson', '1990-06-29', '4 Union Grove, Aberdeen, AB10 6SY'),
('Dr Samuel Okonkwo', '1976-09-12', '33 Princess Road, Manchester, M15 5AS'),
('Dr Harriet Pemberton', '1960-03-03', '1 Church Lane, Winchester, SO23 9EF'),
('Dr Vikram Singh', '1981-01-08', '72 The Broadway, Southall, UB1 1QF'),
('Dr Emily Watson', '1979-10-20', '16 Queens Road, Brighton, BN1 3XE'),
('Dr Nathaniel Brooks', '1967-08-01', '55 London Road, Reading, RG1 5BJ'),
('Dr Ayesha Khan', '1988-05-16', '9 Dunstable Road, Luton, LU4 8AB'),
('Dr Matthew Robinson', '1974-11-28', '28 Bootham, York, YO30 7BW'),
('Dr Kezia Thompson', '1983-07-02', '44 Chapeltown Road, Leeds, LS7 3AW'),
('Dr Andrew Stewart', '1962-04-14', '12 Perth Road, Dundee, DD1 4LN'),
('Dr Ngozi Eze', '1980-02-19', '70 Old Kent Road, London, SE1 4NJ'),
('Dr Lucy Hamilton', '1991-09-24', '3 Market Street, St Andrews, KY16 9NS'),
('Dr Hassan Abdi', '1977-06-08', '19 Easton Road, Bristol, BS5 0DY'),
('Dr Margaret Ellis', '1959-12-11', '8 Cathedral Close, Exeter, EX1 1EZ'),
('Dr Ravi Chandran', '1972-03-07', '31 Narborough Road, Leicester, LE3 0LE'),
('Dr Jessica Turner', '1985-10-30', '57 Gloucester Road, Bristol, BS7 8AD'),
('Dr Euan Fraser', '1969-05-25', '6 Culduthel Road, Inverness, IV2 4AB'),
('Dr Yasmin Choudhury', '1987-01-17', '83 Brick Lane, London, E1 6QL'),
('Dr Christopher Walsh', '1965-08-21', '24 Smithdown Road, Liverpool, L15 2HA'),
('Dr Abigail Price', '1990-04-04', '10 Cathedral Road, Cardiff, CF11 9LJ'),
('Dr Dev Kapoor', '1978-12-26', '15 Soho Road, Birmingham, B21 9SN'),
('Dr Rebecca Shaw', '1973-07-13', '39 Lord Street, Southport, PR8 1PD'),
('Dr Joseph Adebayo', '1982-11-09', '62 Woolwich Road, London, SE7 7RL'),
('Dr Catriona McKenzie', '1961-02-28', '18 Dumbarton Road, Glasgow, G11 6PA'),
('Dr Hamza Iqbal', '1989-06-15', '27 Alum Rock Road, Birmingham, B8 1JB'),
('Dr Victoria Lane', '1970-09-18', '5 High Street, Cheltenham, GL50 1DZ'),
('Dr Luca Rossi', '1984-01-31', '42 Albert Road, Southsea, PO5 2SL'),
('Dr Bethan Jenkins', '1976-04-27', '11 North Parade, Aberystwyth, SY23 2JN'),
('Dr Kofi Asante', '1967-10-05', '36 Seven Sisters Road, London, N7 6AA'),
('Dr Amy Collins', '1992-03-14', '20 Westgate Road, Newcastle upon Tyne, NE1 4AF'),
('Dr Sunil Nair', '1963-06-22', '58 Whitchurch Road, Cardiff, CF14 3LX'),
('Dr Laura Mitchell', '1981-08-09', '7 Abington Square, Northampton, NN1 4AE'),
('Dr Ibrahim Osman', '1975-11-16', '14 Stapleton Road, Bristol, BS5 0QR'),
('Dr Rosemary Atkinson', '1958-07-29', '3 Abbey Road, Malvern, WR14 3HG'),
('Dr Ethan Ward', '1991-12-02', '66 Commercial Road, Portsmouth, PO1 4BU'),
('Dr Nadia Hassan', '1986-02-11', '19 Wilbraham Road, Manchester, M21 9JY'),
('Dr Jack O''Neill', '1968-05-07', '40 Falls Road, Belfast, BT12 4PD'),
('Dr Chloe Bailey', '1983-09-26', '9 Silver Street, Lincoln, LN2 1DY'),
('Dr Anil Desai', '1960-11-13', '84 Harrow Road, London, W2 5ED'),
('Dr Megan Lloyd', '1988-03-01', '25 Bridge Street, Chester, CH1 1NG'),
('Dr Femi Ogunleye', '1979-06-18', '31 Coldharbour Lane, London, SE5 9NR'),
('Dr Alistair Reid', '1964-01-20', '17 Great Western Road, Glasgow, G4 9AH'),
('Dr Sana Ahmed', '1990-10-08', '45 Burley Road, Leeds, LS3 1JX'),
('Dr Henry Fletcher', '1971-04-30', '2 Castle Street, Norwich, NR2 1PH'),
('Dr Leila Haddad', '1985-07-24', '12 Clarendon Park Road, Leicester, LE2 3AF'),
('Dr Edward Palmer', '1966-12-05', '50 Trumpington Street, Cambridge, CB2 1RG'),
('Dr Kirsty Douglas', '1980-05-03', '8 Leith Walk, Edinburgh, EH6 8RT'),
('Dr Adeel Raza', '1987-08-12', '23 Wakefield Road, Huddersfield, HD5 9AA'),
('Dr Philippa Grant', '1962-09-16', '4 Pittville Lawn, Cheltenham, GL52 2BY'),
('Dr Marcus Johnson', '1975-02-22', '37 Stoney Stanton Road, Coventry, CV1 4FS'),
('Dr Ruth Abernethy', '1969-10-10', '15 Lisburn Road, Belfast, BT9 7AA'),
('Dr Arif Chowdhury', '1982-06-27', '91 Commercial Road, London, E1 1RD'),
('Dr Gemma Holt', '1989-01-06', '6 Mutley Plain, Plymouth, PL4 6LE'),
('Dr Stephen Marsh', '1958-11-19', '21 St Giles, Oxford, OX1 3LD'),
('Dr Tolu Bankole', '1991-04-11', '13 Ilford Lane, Ilford, IG1 2RR'),
('Dr Jasmine Kaur', '1986-07-31', '48 Lady Margaret Road, Southall, UB1 2PH'),
('Dr Duncan Mackay', '1963-03-23', '5 Port Street, Stirling, FK8 2EJ'),
('Dr Holly Spencer', '1984-12-14', '30 Newland Avenue, Hull, HU5 3AF'),
('Dr Yusra Mahmood', '1992-06-06', '17 Manningham Lane, Bradford, BD1 3BN'),
('Dr Peter Lawson', '1960-08-02', '9 Warwick Road, Carlisle, CA1 1DH'),
('Dr Esther Adjei', '1978-01-25', '52 Lewisham Way, London, SE14 6NP'),
('Dr Connor Byrne', '1985-09-14', '14 Antrim Road, Belfast, BT15 2AY'),
('Dr Anjali Bose', '1973-11-01', '26 Wellington Road South, Stockport, SK1 3TA'),
('Dr Joshua Hartley', '1990-02-08', '3 Fishergate, Preston, PR1 2UH'),
('Dr Farhan Qureshi', '1971-07-09', '68 Cheetham Hill Road, Manchester, M8 8EQ'),
('Dr Isabel Fernandes', '1981-05-20', '11 South Street, Dorchester, DT1 1DE');

UPDATE Doctors
SET hospital_id = (
    SELECT hospital_id
    FROM Hospitals
    ORDER BY RAND()
    LIMIT 1
)
WHERE hospital_id IS NULL;
