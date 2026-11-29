-- 1. Create Hospitals table

-- 2. Insert 40 generated hospital's data

USE hospital_db;

CREATE TABLE Hospitals (
hospital_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
name varchar(255) NOT NULL UNIQUE,
address varchar(255) NOT NULL,
number_of_beds INT unsigned NOT NULL,
hospital_type varchar(255) NOT NULL,
accreditation_year INT NOT NULL,
emergency_services BOOLEAN NOT NULL,
PRIMARY KEY (hospital_id)
);

INSERT INTO Hospitals (name, address, number_of_beds, hospital_type, accreditation_year, emergency_services) VALUES
('Royal Devon & Exe General Hospital', '24 Barrack Road, Exeter', 740, 'Teaching', 2016, 1), 
('St. Jude Infirmary', '118 Victoria Street, Bristol', 580, 'General', 1986, 1), 
('Northern Star Community Hospital', '14 Church Lane, York', 145, 'Community', 2011, 0), 
('Cotswold Orthopedic & Joint Centre', '88 Lansdown Road, Cheltenham', 90, 'Specialty', 2016, 0), 
('Severn Valley General Hospital', '310 Broad Street, Worcester', 390, 'General', 1995, 1), 
('Clydebank Major Trauma Centre', '450 Dumbarton Road, Glasgow', 820, 'Trauma Center', 1981, 1), 
('Pennine Ridge Rehabilitation Unit', '62 Moorgate Road, Sheffield', 160, 'Rehabilitation', 2009, 0), 
('Thameside Children’s Hospital', '95 Blackfriars Road, London', 310, 'Pediatric', 1992, 1), 
('Loch Lomond Mental Health Hospital', '19 Station Road, Stirling', 180, 'Psychiatric', 2004, 0), 
('Cambridgeshire University Medical Centre', '500 Hills Road, Cambridge', 910, 'Teaching', 1971, 1), 
('Solent Bay Community Hospital', '73 Palmerston Road, Portsmouth', 135, 'Community', 2013, 1), 
('Chiltern Heart & Vascular Institute', '204 High Street, High Wycombe', 115, 'Specialty', 2018, 0), 
('Mendips Regional Hospital', '340 Wells Road, Bath', 485, 'General', 1990, 1), 
('Ayrshire Older Adult Care Hospital', '58 Harbour Street, Ayr', 170, 'Specialty', 2010, 0), 
('East Anglia Surgical Centre', '810 Ipswich Road, Norwich', 100, 'Specialty', 2019, 0), 
('Snowdonia Highland Medical Centre', '112 High Street, Bangor', 360, 'General', 1988, 1), 
('Derwent Valley Community Hospital', '275 Matlock Road, Derby', 210, 'Community', 2002, 1), 
('Mersey Oncology & Radiotherapy Centre', '640 Mount Pleasant, Liverpool', 225, 'Specialty', 2007, 0), 
('Weald Memorial Hospital', '156 Ashford Road, Maidstone', 330, 'General', 1997, 1), 
('Humber Estuary Maternity & Infant Hospital', '420 Ferensway, Hull', 165, 'Specialty', 2014, 1), 
('Tamarisk Park Community Hospital', '89 Fore Street, Truro', 125, 'Community', 2008, 0), 
('Peak District Neurological Centre', '302 Buxton Road, Chesterfield', 110, 'Specialty', 2015, 0), 
('Tyne & Wear General Hospital', '710 Westgate Road, Newcastle upon Tyne', 520, 'General', 1993, 1), 
('Belfast Harbour Veterans Medical Centre', '260 Donegall Quay, Belfast', 460, 'General', 1984, 1), 
('Wye Valley Children’s Specialty Unit', '77 Commercial Street, Hereford', 120, 'Pediatric', 2012, 0), 
('Grampian North Trauma Centre', '930 Union Street, Aberdeen', 670, 'Trauma Center', 1987, 1), 
('Gower Peninsula Rural Hospital', '44 Gower Road, Swansea', 75, 'Community', 2017, 1), 
('Forth Bridge Behavioral Health Centre', '188 Queensferry Road, Edinburgh', 150, 'Psychiatric', 2005, 0), 
('Midlands Academic Teaching Hospital', '1050 Edgbaston Park Road, Birmingham', 880, 'Teaching', 2019, 1), 
('Cheviot Hills Recovery & Rehab', '63 Market Place, Berwick-upon-Tweed', 130, 'Rehabilitation', 2011, 0), 
('Ouse Valley Medical Centre', '412 Bedford Road, Northampton', 375, 'General', 1999, 1), 
('Fens & Marsh Community Hospital', '91 Wisbech Road, King’s Lynn', 150, 'Community', 2006, 1), 
('Cornish Coast Eye & Ear Infirmary', '54 Lemon Street, Truro', 65, 'Specialty', 2020, 0), 
('Cumbria Fells Regional Hospital', '680 Botchergate, Carlisle', 410, 'General', 1991, 1), 
('South Downs Children’s Medical Centre', '230 Western Road, Brighton', 295, 'Pediatric', 1996, 1), 
('Brecon Beacons Mental Wellbeing Unit', '37 Lion Street, Brecon', 115, 'Psychiatric', 2013, 0), 
('Lothian University Hospital', '1200 Lauriston Place, Edinburgh', 940, 'Teaching', 2020, 1), 
('Solway Firth Community Clinic', '84 High Street, Dumfries', 85, 'Community', 2014, 0), 
('Warwickshire Cardiac & Thoracic Centre', '515 Kenilworth Road, Coventry', 140, 'Specialty', 2017, 0), 
('Lincs Wolds Memorial Hospital', '290 Mercer Row, Louth', 280, 'General', 2001, 1);
