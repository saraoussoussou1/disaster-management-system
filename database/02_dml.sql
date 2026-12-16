-- LOCATIONS
INSERT INTO locations (city, district, region) VALUES
('Mersin',  'Yenisehir',     'Mediterranean'),
('Mersin',  'Tarsus',        'Mediterranean'),
('Adana',   'Seyhan',        'Mediterranean'),
('Hatay',   'Antakya',       'Mediterranean'),
('Izmir',   'Bornova',       'Aegean'),
('Antalya', 'Konyaalti',     'Mediterranean'),
('Kyrenia', 'Girne Center',  'Northern Cyprus'),
('Nicosia', 'Lefkosa Center','Northern Cyprus');

-- DISASTERS
INSERT INTO disasters (name, disaster_type, location_id, start_date, end_date, severity_level, status) VALUES
('Antakya Major Earthquake',  'earthquake',          4, '2023-02-06', '2023-03-20', 5, 'resolved'),
('Tarsus Flash Flood',        'flood',               2, '2024-12-10', '2024-12-18', 3, 'resolved'),
('Izmir Forest Wildfire',     'wildfire',            5, '2025-07-14', '2025-07-25', 4, 'resolved'),
('Antalya Winter Storm',      'storm',               6, '2025-11-02', '2025-11-05', 2, 'resolved'),
('Adana Industrial Fire',     'industrial_accident', 3, '2026-03-18', '2026-03-20', 3, 'resolved'),
('Girne Hills Wildfire',      'wildfire',            7, '2026-08-09', NULL,         4, 'active'),
('Mersin Coastal Flood',      'flood',               1, '2026-10-21', NULL,         3, 'contained'),
('Nicosia Earthquake',        'earthquake',          8, '2026-11-10', NULL,         4, 'active');

-- SHELTERS
INSERT INTO shelters (name, location_id, capacity, current_occupancy, opening_date) VALUES
('Antakya Sports Hall',       4,  800,  640, '2023-02-07'),
('Antakya Tent Camp',         4, 1500, 1320, '2023-02-09'),
('Tarsus Primary School',     2,  250,  180, '2024-12-11'),
('Bornova Community Center',  5,  300,  120, '2025-07-15'),
('Konyaalti Youth Hall',      6,  200,   60, '2025-11-03'),
('Seyhan Municipal Hall',     3,  400,   90, '2026-03-18'),
('Girne Stadium Shelter',     7,  600,  410, '2026-08-10'),
('Girne High School',         7,  350,  350, '2026-08-11'),
('Yenisehir Culture Center',  1,  500,  275, '2026-10-22'),
('Lefkosa Arena Shelter',     8,  700,  520, '2026-11-11');

--Victims
INSERT INTO victims (first_name, last_name, birth_date, gender, injury_status, disaster_id, shelter_id, registered_date) VALUES
('Ayse',   'Yilmaz',  '1985-03-12', 'F', 'minor',    1, 1,    '2023-02-08'),
('Mehmet', 'Kaya',    '1978-07-25', 'M', 'serious',  1, NULL, '2023-02-07'),
('Zeynep', 'Demir',   '2012-11-02', 'F', 'unharmed', 1, 2,    '2023-02-10'),
('Ali',    'Celik',   '1960-01-30', 'M', 'critical', 1, NULL, '2023-02-07'),
('Fatma',  'Sahin',   '1990-05-18', 'F', 'minor',    1, 2,    '2023-02-11'),
('Hasan',  'Ozturk',  '2008-09-09', 'M', 'unharmed', 1, 1,    '2023-02-09'),
('Elif',   'Arslan',  '1995-12-01', 'F', 'unharmed', 2, 3,    '2024-12-11'),
('Mustafa','Aydin',   '1972-04-14', 'M', 'minor',    2, 3,    '2024-12-12'),
('Selin',  'Koc',     '2015-06-21', 'F', 'unharmed', 2, 3,    '2024-12-12'),
('Emre',   'Polat',   '1988-08-08', 'M', 'missing',  3, NULL, '2025-07-15'),
('Deniz',  'Yildiz',  '1983-02-27', 'F', 'minor',    3, 4,    '2025-07-16'),
('Burak',  'Gunes',   '1999-10-10', 'M', 'unharmed', 4, 5,    '2025-11-03'),
('Merve',  'Tekin',   '1975-03-03', 'F', 'minor',    5, 6,    '2026-03-19'),
('Kemal',  'Aksoy',   '1967-09-19', 'M', 'serious',  5, NULL, '2026-03-18'),
('Hulya',  'Erdogan', '1992-01-15', 'F', 'unharmed', 6, 7,    '2026-08-10'),
('Cem',    'Karaca',  '2010-04-04', 'M', 'unharmed', 6, 8,    '2026-08-11'),
('Nilay',  'Ozkan',   '1980-06-30', 'F', 'minor',    6, 8,    '2026-08-11'),
('Osman',  'Bulut',   '1955-11-23', 'M', 'serious',  7, 9,    '2026-10-22'),
('Gamze',  'Turan',   '2004-07-07', 'F', 'unharmed', 7, 9,    '2026-10-23'),
('Yusuf',  'Cetin',   '1986-12-12', 'M', 'critical', 8, NULL, '2026-11-10'),
('Sevgi',  'Uysal',   '2018-02-14', 'F', 'unharmed', 8, 10,   '2026-11-11'),
('Baran',  'Kurt',    '1991-05-05', 'M', 'minor',    8, 10,   '2026-11-12');

-- RESCUE TEAMS
INSERT INTO rescue_teams (team_name, team_type, member_count, disaster_id, deployment_date, return_date) VALUES
('Hatay Search Unit Alpha',   'search_rescue', 45, 1, '2023-02-06', '2023-03-10'),
('Mersin Medical Response',   'medical',       30, 1, '2023-02-07', '2023-03-15'),
('Adana Fire Brigade 3',      'fire',          25, 1, '2023-02-06', '2023-02-28'),
('Army Logistics Corps',      'logistics',     60, 1, '2023-02-08', '2023-03-20'),
('Tarsus Rescue Team',        'search_rescue', 18, 2, '2024-12-10', '2024-12-16'),
('Mersin Medical Response 2', 'medical',       12, 2, '2024-12-11', '2024-12-17'),
('Izmir Fire Brigade 1',      'fire',          40, 3, '2025-07-14', '2025-07-24'),
('Aegean Air Support',        'military',      22, 3, '2025-07-15', '2025-07-23'),
('Antalya Rescue Unit',       'search_rescue', 15, 4, '2025-11-02', '2025-11-04'),
('Adana Fire Brigade 5',      'fire',          28, 5, '2026-03-18', '2026-03-20'),
('Adana Medical Team',        'medical',       14, 5, '2026-03-18', '2026-03-20'),
('Kyrenia Fire Brigade',      'fire',          35, 6, '2026-08-09', NULL),
('Cyprus Air Support Unit',   'military',      20, 6, '2026-08-10', NULL),
('Mersin Flood Response',     'search_rescue', 26, 7, '2026-10-21', NULL),
('Nicosia Search Unit',       'search_rescue', 50, 8, '2026-11-10', NULL),
('Nicosia Field Hospital',    'medical',       32, 8, '2026-11-10', NULL);


INSERT INTO relief_supplies (item_name, category, quantity, disaster_id, shelter_id, delivery_date, expiry_date) VALUES
('Bottled Water 1.5L',    'water',    5000.00, 1, 1,  '2023-02-08', '2024-02-08'),
('Canned Food Boxes',     'food',     1200.00, 1, 2,  '2023-02-10', '2024-08-10'),
('Wool Blankets',         'clothing', 2500.00, 1, 2,  '2023-02-09', NULL),
('First Aid Kits',        'medical',   300.00, 1, 1,  '2023-02-08', '2025-02-08'),
('Winter Tents',          'shelter',   400.00, 1, 2,  '2023-02-12', NULL),
('Bottled Water 1.5L',    'water',    1500.00, 2, 3,  '2024-12-12', '2025-12-12'),
('Hot Meal Packs',        'food',      800.00, 2, 3,  '2024-12-12', '2024-12-20'),
('Fire Retardant Masks',  'medical',   600.00, 3, 4,  '2025-07-16', '2027-07-16'),
('Bottled Water 1.5L',    'water',     900.00, 3, 4,  '2025-07-16', '2026-07-16'),
('Emergency Food Boxes',  'food',      350.00, 4, 5,  '2025-11-03', '2026-11-03'),
('Diesel Fuel (liters)',  'fuel',     2000.00, 5, 6,  '2026-03-19', NULL),
('Bottled Water 1.5L',    'water',    3000.00, 6, 7,  '2026-08-10', '2026-12-05'),
('Canned Food Boxes',     'food',      900.00, 6, 8,  '2026-08-11', '2026-12-15'),
('Medical Supply Pack',   'medical',   250.00, 7, 9,  '2026-10-22', '2028-10-22'),
('Wool Blankets',         'clothing', 1200.00, 7, 9,  '2026-10-23', NULL),
('Bottled Water 1.5L',    'water',    4000.00, 8, 10, '2026-11-11', '2027-05-11'),
('Winter Tents',          'shelter',   300.00, 8, 10, '2026-11-12', NULL),
('Baby Food Packs',       'food',      500.00, 8, 10, '2026-11-12', '2026-12-30');

-- HOSPITALS
INSERT INTO hospitals (name, city, bed_capacity, opening_date) VALUES
('Antakya Central Hospital',   'Hatay',   650,  '1998-05-14'),
('Tarsus General Hospital',    'Mersin',  300,  '2005-09-01'),
('Izmir Bornova Hospital',     'Izmir',   420,  '2001-03-20'),
('Adana Regional Hospital',    'Adana',   900,  '2013-11-02'),
('Kyrenia General Hospital',   'Kyrenia', 250,  '1995-06-18'),
('Nicosia Central Hospital',   'Nicosia', 700,  '1988-01-10'),
('Mersin Coastal Hospital',    'Mersin',  1000, '2019-04-25');

INSERT INTO volunteers (first_name, last_name, skill, phone, registered_date) VALUES
('Leyla', 'Ozdemir', 'medical',     '+90 500 111 0001', '2023-02-07'),
('Murat', 'Yavuz',   'search',      '+90 500 111 0002', '2023-02-06'),
('Selma', 'Aksu',    'logistics',   '+90 500 111 0003', '2024-12-10'),
('Tolga', 'Basar',   'driving',     '+90 500 111 0004', '2025-07-13'),
('Nur',   'Cinar',   'cooking',     '+90 500 111 0005', '2023-02-09'),
('Kaan',  'Dogan',   'translation', '+357 99 000 006',  '2026-08-08'),
('Aylin', 'Erol',    'medical',     '+357 99 000 007',  '2026-08-09'),
('Berk',  'Fidan',   'search',      '+357 99 000 008',  '2026-11-10'),
('Defne', 'Gunduz',  'logistics',   '+90 500 111 0009', '2026-10-20'),
('Emir',  'Hasan',   'driving',     '+90 500 111 0010', '2025-11-01');

-- VOLUNTEER_ASSIGNMENTS
INSERT INTO volunteer_assignments (volunteer_id, disaster_id, role, start_date, end_date) VALUES
(1, 1, 'First aid',          '2023-02-07', '2023-03-12'),
(2, 1, 'Search coordinator', '2023-02-06', '2023-03-05'),
(5, 1, 'Meal preparation',   '2023-02-09', '2023-03-15'),
(3, 2, 'Supply transport',   '2024-12-10', '2024-12-16'),
(1, 2, 'First aid',          '2024-12-11', '2024-12-14'),
(4, 3, 'Driver',             '2025-07-14', '2025-07-22'),
(2, 3, 'Search support',     '2025-07-15', '2025-07-20'),
(10,4, 'Driver',             '2025-11-02', '2025-11-04'),
(6, 6, 'Translator',         '2026-08-09', NULL),
(7, 6, 'First aid',          '2026-08-09', NULL),
(9, 7, 'Warehouse manager',  '2026-10-21', '2026-11-18'),
(3, 7, 'Supply transport',   '2026-10-22', NULL),
(8, 8, 'Search support',     '2026-11-10', NULL),
(7, 8, 'First aid',          '2026-11-11', NULL);

-- SHELTER_ROOMS
INSERT INTO shelter_rooms (shelter_id, room_no, floor, room_capacity, last_inspection) VALUES
(1, 1, 0, 300, '2026-11-20'),
(1, 2, 0, 300, '2026-11-20'),
(1, 3, 1, 200, '2026-09-15'),
(2, 1, 0, 500, '2026-10-02'),
(2, 2, 0, 500, '2026-10-02'),
(2, 3, 0, 500, '2026-10-02'),
(3, 1, 0, 125, '2026-08-30'),
(3, 2, 1, 100, '2026-08-30'),
(7, 1, 0, 300, '2026-12-01'),
(7, 2, 0, 280, '2026-12-01'),
(8, 1, 0, 200, '2026-12-01'),
(8, 2, 1, 150, '2026-11-25'),
(10, 1, 0, 250, '2026-12-05'),
(10, 2, 0, 250, '2026-12-05'),
(10, 3, 1, 200, '2026-10-20');

--UPDATEs
UPDATE disasters
SET status = 'resolved', end_date = '2026-11-20'
WHERE name = 'Mersin Coastal Flood';

--UPDATE shelters
SET current_occupancy = 560
WHERE name = 'Lefkosa Arena Shelter';

--UPDATE victims
SET injury_status = 'serious'
WHERE first_name = 'Yusuf' AND last_name = 'Cetin';

--UPDATE rescue_teams
SET return_date = '2026-11-22'
WHERE team_name = 'Mersin Flood Response';

-- UPDATE 5: link victims to the hospital that treats them
UPDATE victims SET hospital_id = (SELECT hospital_id FROM hospitals WHERE name = 'Antakya Central Hospital')
WHERE disaster_id = 1 AND last_name IN ('Kaya', 'Celik');

UPDATE victims SET hospital_id = (SELECT hospital_id FROM hospitals WHERE name = 'Adana Regional Hospital')
WHERE last_name = 'Aksoy';

UPDATE victims SET hospital_id = (SELECT hospital_id FROM hospitals WHERE name = 'Nicosia Central Hospital')
WHERE last_name = 'Cetin';

UPDATE victims SET hospital_id = (SELECT hospital_id FROM hospitals WHERE name = 'Mersin Coastal Hospital')
WHERE last_name = 'Bulut';

-- UPDATE 6: ISA columns of rescue_teams
UPDATE rescue_teams SET doctors_count = CASE team_name
    WHEN 'Mersin Medical Response'   THEN 8
    WHEN 'Mersin Medical Response 2' THEN 4
    WHEN 'Adana Medical Team'        THEN 5
    WHEN 'Nicosia Field Hospital'    THEN 12
END
WHERE team_type = 'medical';

UPDATE rescue_teams SET fire_trucks = CASE team_name
    WHEN 'Adana Fire Brigade 3' THEN 6
    WHEN 'Izmir Fire Brigade 1' THEN 9
    WHEN 'Adana Fire Brigade 5' THEN 5
    WHEN 'Kyrenia Fire Brigade' THEN 7
END
WHERE team_type = 'fire';

UPDATE rescue_teams SET search_dogs = CASE team_name
    WHEN 'Hatay Search Unit Alpha' THEN 10
    WHEN 'Tarsus Rescue Team'      THEN 4
    WHEN 'Mersin Flood Response'   THEN 5
    WHEN 'Nicosia Search Unit'     THEN 8
END
WHERE team_type = 'search_rescue';

--DELETEs
DELETE FROM victims
WHERE first_name = 'Baran' AND last_name = 'Kurt';

DELETE FROM relief_supplies
WHERE item_name = 'Hot Meal Packs';

DELETE FROM rescue_teams
WHERE team_name = 'Antalya Rescue Unit';
 


