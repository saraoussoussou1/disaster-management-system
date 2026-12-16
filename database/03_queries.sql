-- Query 1: Which disasters were the most severe?
SELECT name, disaster_type, severity_level, status
FROM disasters
ORDER BY severity_level DESC, name;

-- Query 2: How many victims are in each condition?
SELECT injury_status, COUNT(*) AS number_of_victims
FROM victims
GROUP BY injury_status
ORDER BY number_of_victims DESC;

-- Query 3: How full is each shelter, in percent?
SELECT name, capacity, current_occupancy,
       ROUND(current_occupancy * 100.0 / capacity, 1) AS occupancy_percent
FROM shelters
ORDER BY occupancy_percent DESC;

-- Query 4: How many days did each finished disaster last?
SELECT name, start_date, end_date,
       end_date - start_date AS duration_days
FROM disasters
WHERE end_date IS NOT NULL
ORDER BY duration_days DESC;

-- Query 5: How old is each victim?
SELECT UPPER(last_name) || ' ' || INITCAP(first_name) AS full_name,
       EXTRACT(YEAR FROM AGE(CURRENT_DATE, birth_date))::INT AS age
FROM victims
ORDER BY age DESC;

-- Query 6: Where did each disaster happen?
SELECT d.name, d.disaster_type, l.city, l.district, l.region
FROM disasters d
JOIN locations l ON d.location_id = l.location_id
ORDER BY d.start_date;

-- Query 7: How many victims per disaster?
SELECT d.name, COUNT(v.victim_id) AS total_victims
FROM disasters d
LEFT JOIN victims v ON v.disaster_id = d.disaster_id
GROUP BY d.disaster_id, d.name
ORDER BY total_victims DESC;

-- Query 8: Which shelter is each victim in?
SELECT v.first_name || ' ' || v.last_name AS victim,
       v.injury_status,
       COALESCE(s.name, 'No shelter (hospital or missing)') AS shelter
FROM victims v
LEFT JOIN shelters s ON v.shelter_id = s.shelter_id
ORDER BY shelter, victim;

-- Query 9: Supply totals and averages per category
SELECT category,
       COUNT(*) AS number_of_deliveries,
       SUM(quantity) AS total_quantity,
       ROUND(AVG(quantity), 1) AS average_quantity
FROM relief_supplies
GROUP BY category
ORDER BY total_quantity DESC;

-- Query 10: How many rescuers per disaster?
SELECT d.name,
       COUNT(t.team_id) AS number_of_teams,
       SUM(t.member_count) AS total_rescuers
FROM disasters d
JOIN rescue_teams t ON t.disaster_id = d.disaster_id
GROUP BY d.disaster_id, d.name
ORDER BY total_rescuers DESC;

-- Query 11: Which regions had 2 or more disasters?
SELECT l.region,
       COUNT(d.disaster_id) AS number_of_disasters,
       ROUND(AVG(d.severity_level), 2) AS average_severity
FROM disasters d
JOIN locations l ON d.location_id = l.location_id
GROUP BY l.region
HAVING COUNT(d.disaster_id) >= 2
ORDER BY number_of_disasters DESC;

-- Query 12: Which shelters have more people than the average shelter?
SELECT name, current_occupancy,
       ROUND((SELECT AVG(current_occupancy) FROM shelters), 1) AS average_occupancy
FROM shelters
WHERE current_occupancy > (SELECT AVG(current_occupancy) FROM shelters)
ORDER BY current_occupancy DESC;

-- Query 13: Who are the victims of severe disasters (severity 4 or 5)?
SELECT v.first_name, v.last_name, v.injury_status,
       (SELECT d.name FROM disasters d WHERE d.disaster_id = v.disaster_id) AS disaster
FROM victims v
WHERE v.disaster_id IN (SELECT disaster_id FROM disasters WHERE severity_level >= 4)
ORDER BY disaster, v.last_name;

-- Query 14: Which supplies expire in the next 30 days?
SELECT item_name, quantity, expiry_date,
       expiry_date - CURRENT_DATE AS days_left
FROM relief_supplies
WHERE expiry_date BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '30 days'
ORDER BY expiry_date;

-- Query 15: Is each supply expired, expiring soon, or still valid?
SELECT item_name, delivery_date, expiry_date,
       CASE
         WHEN expiry_date IS NULL THEN 'No expiry'
         WHEN expiry_date < CURRENT_DATE THEN 'Expired'
         WHEN expiry_date <= CURRENT_DATE + INTERVAL '30 days' THEN 'Expiring soon'
         ELSE 'Valid'
       END AS supply_status
FROM relief_supplies
ORDER BY expiry_date NULLS LAST;

-- Query 16: How many victims were registered each month?
SELECT TO_CHAR(registered_date, 'YYYY-MM') AS month,
       COUNT(*) AS victims_registered
FROM victims
GROUP BY TO_CHAR(registered_date, 'YYYY-MM')
ORDER BY month;

-- Query 17: Rank the disasters by number of victims
SELECT d.name,
       COUNT(v.victim_id) AS total_victims,
       RANK() OVER (ORDER BY COUNT(v.victim_id) DESC) AS victim_rank
FROM disasters d
LEFT JOIN victims v ON v.disaster_id = d.disaster_id
GROUP BY d.disaster_id, d.name
ORDER BY victim_rank, d.name;

-- Query 18: Which disasters have no rescue team assigned?
SELECT d.name, d.disaster_type, d.start_date
FROM disasters d
WHERE NOT EXISTS (
    SELECT 1 FROM rescue_teams t WHERE t.disaster_id = d.disaster_id
);

-- Query 19: How many victims does each hospital treat?
SELECT h.name AS hospital, h.city, h.bed_capacity, 
       COUNT(v.victim_id) AS victims_treated, 
       COALESCE(STRING_AGG(v.first_name || ' ' || v.last_name, ', ' ORDER BY v.last_name), 'none') AS patients 
FROM hospitals h 
LEFT JOIN victims v ON v.hospital_id = h.hospital_id 
GROUP BY h.hospital_id, h.name, h.city, h.bed_capacity 
ORDER BY victims_treated DESC, h.name; 

-- Query 20: Which volunteers worked on each disaster, and for how many days?
SELECT d.name AS disaster,
       vo.first_name || ' ' || vo.last_name AS volunteer,
       vo.skill, va.role, va.start_date,
       COALESCE(va.end_date, CURRENT_DATE) - va.start_date AS days_served,
       CASE WHEN va.end_date IS NULL THEN 'ongoing' ELSE 'finished' END AS assignment_status
FROM volunteer_assignments va
JOIN volunteers vo ON vo.volunteer_id = va.volunteer_id
JOIN disasters d   ON d.disaster_id   = va.disaster_id
ORDER BY d.start_date, vo.last_name;

-- Query 21: Which volunteers helped in more than one disaster?
SELECT vo.first_name || ' ' || vo.last_name AS volunteer,
       COUNT(*) AS disasters_served,
       STRING_AGG(d.name, ' | ' ORDER BY d.start_date) AS disasters
FROM volunteers vo
JOIN volunteer_assignments va ON va.volunteer_id = vo.volunteer_id
JOIN disasters d ON d.disaster_id = va.disaster_id
GROUP BY vo.volunteer_id, vo.first_name, vo.last_name
HAVING COUNT(*) > 1
ORDER BY disasters_served DESC, volunteer;

-- Query 22: How much of each shelter's capacity is covered by its rooms?
SELECT s.name AS shelter, s.capacity,
       COUNT(r.room_no) AS rooms,
       SUM(r.room_capacity) AS total_room_capacity,
       ROUND(SUM(r.room_capacity) * 100.0 / s.capacity, 1) AS percent_covered,
       CASE WHEN SUM(r.room_capacity) >= s.capacity THEN 'fully mapped'
            ELSE 'partly mapped' END AS room_mapping
FROM shelters s
JOIN shelter_rooms r ON r.shelter_id = s.shelter_id
GROUP BY s.shelter_id, s.name, s.capacity
ORDER BY percent_covered DESC, shelter;

-- Query 23: Equipment by kind of rescue team (ISA: medical, fire, search)
SELECT team_type,
       COUNT(*) AS teams,
       SUM(member_count) AS members,
       COALESCE(SUM(doctors_count), 0) AS doctors,
       COALESCE(SUM(fire_trucks), 0)   AS fire_trucks,
       COALESCE(SUM(search_dogs), 0)   AS search_dogs
FROM rescue_teams
GROUP BY team_type
ORDER BY teams DESC, team_type;

-- Query 24: Which shelter rooms have not been inspected for more than 30 days?
SELECT s.name AS shelter, r.room_no, r.floor, r.last_inspection,
       CURRENT_DATE - r.last_inspection AS days_since_inspection
FROM shelter_rooms r
JOIN shelters s ON s.shelter_id = r.shelter_id
WHERE CURRENT_DATE - r.last_inspection > 30
ORDER BY days_since_inspection DESC, s.name, r.room_no;



