
-- 1. LOCATIONS 
CREATE TABLE locations ( 
    location_id SERIAL PRIMARY KEY, 
    city        VARCHAR(60) NOT NULL, 
    district    VARCHAR(60) NOT NULL, 
    region      VARCHAR(60) NOT NULL, 
    CONSTRAINT uq_location UNIQUE (city, district) 
); 

-- 2. DISASTERS 
CREATE TABLE disasters ( 
    disaster_id    SERIAL PRIMARY KEY, 
    name           VARCHAR(120) NOT NULL, 
    disaster_type  VARCHAR(30) NOT NULL 
                   CHECK (disaster_type IN ('earthquake','flood','wildfire','storm','landslide','industrial_accident')), 
    location_id    INT NOT NULL REFERENCES locations(location_id), 
    start_date     DATE NOT NULL DEFAULT CURRENT_DATE, 
    end_date       DATE, 
    severity_level INT NOT NULL CHECK (severity_level BETWEEN 1 AND 5), 
    status         VARCHAR(15) NOT NULL DEFAULT 'active' 
                   CHECK (status IN ('active','contained','resolved')), 
    CONSTRAINT chk_disaster_dates CHECK (end_date IS NULL OR end_date >= start_date) 
); 

-- 3. SHELTERS 
CREATE TABLE shelters ( 
    shelter_id        SERIAL PRIMARY KEY, 
    name              VARCHAR(100) NOT NULL, 
    location_id       INT NOT NULL REFERENCES locations(location_id), 
    capacity          INT NOT NULL CHECK (capacity > 0), 
    current_occupancy INT NOT NULL DEFAULT 0 CHECK (current_occupancy >= 0), 
    opening_date      DATE NOT NULL DEFAULT CURRENT_DATE, 
    CONSTRAINT chk_occupancy CHECK (current_occupancy <= capacity) 
); 

-- 4. HOSPITALS 
CREATE TABLE hospitals ( 
    hospital_id  SERIAL PRIMARY KEY, 
    name         VARCHAR(100) NOT NULL, 
    city         VARCHAR(60)  NOT NULL, 
    bed_capacity INT NOT NULL CHECK (bed_capacity > 0), 
    opening_date DATE NOT NULL DEFAULT CURRENT_DATE 
); 

-- 5. VICTIMS (shelter_id and hospital_id are optional) 
CREATE TABLE victims ( 
    victim_id       SERIAL PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL, 
    last_name       VARCHAR(50) NOT NULL, 
    birth_date      DATE NOT NULL CHECK (birth_date <= CURRENT_DATE), 
    gender          CHAR(1) NOT NULL CHECK (gender IN ('F','M')), 
    injury_status   VARCHAR(10) NOT NULL DEFAULT 'unknown' 
                    CHECK (injury_status IN ('unharmed','minor','serious','critical','missing','unknown')), 
    disaster_id     INT NOT NULL REFERENCES disasters(disaster_id), 
    shelter_id      INT REFERENCES shelters(shelter_id), 
    registered_date DATE NOT NULL DEFAULT CURRENT_DATE, 
    hospital_id     INT REFERENCES hospitals(hospital_id) 
); 

-- 6. RESCUE_TEAMS 
-- ISA: medical, fire and search teams are special kinds of rescue team. 
-- They are stored in this table; the extra columns are empty for other teams. 
CREATE TABLE rescue_teams ( 
    team_id         SERIAL PRIMARY KEY, 
    team_name       VARCHAR(100) NOT NULL, 
    team_type       VARCHAR(20) NOT NULL 
                    CHECK (team_type IN ('medical','fire','search_rescue','military','logistics')), 
    member_count    INT NOT NULL CHECK (member_count > 0), 
    disaster_id     INT NOT NULL REFERENCES disasters(disaster_id), 
    deployment_date DATE NOT NULL DEFAULT CURRENT_DATE, 
    return_date     DATE, 
    doctors_count   INT CHECK (doctors_count >= 0), 
    fire_trucks     INT CHECK (fire_trucks >= 0), 
    search_dogs     INT CHECK (search_dogs >= 0), 
    CONSTRAINT chk_team_dates CHECK (return_date IS NULL OR return_date >= deployment_date), 
    CONSTRAINT chk_isa CHECK ( 
        (doctors_count IS NULL OR team_type = 'medical') AND 
        (fire_trucks   IS NULL OR team_type = 'fire') AND 
        (search_dogs   IS NULL OR team_type = 'search_rescue') 
    ) 
); 

-- 7. RELIEF_SUPPLIES 
CREATE TABLE relief_supplies ( 
    supply_id     SERIAL PRIMARY KEY, 
    item_name     VARCHAR(100) NOT NULL, 
    category      VARCHAR(20) NOT NULL 
                  CHECK (category IN ('food','water','medical','shelter','clothing','fuel')), 
    quantity      NUMERIC(12,2) NOT NULL CHECK (quantity > 0), 
    disaster_id   INT NOT NULL REFERENCES disasters(disaster_id), 
    shelter_id    INT NOT NULL REFERENCES shelters(shelter_id), 
    delivery_date DATE NOT NULL DEFAULT CURRENT_DATE, 
    expiry_date   DATE, 
    CONSTRAINT chk_supply_dates CHECK (expiry_date IS NULL OR expiry_date >= delivery_date) 
); 

-- 8. VOLUNTEERS 
CREATE TABLE volunteers ( 
    volunteer_id    SERIAL PRIMARY KEY, 
    first_name      VARCHAR(50) NOT NULL, 
    last_name       VARCHAR(50) NOT NULL, 
    skill           VARCHAR(20) NOT NULL 
                    CHECK (skill IN ('medical','search','logistics','translation','driving','cooking')), 
    phone           VARCHAR(25), 
    registered_date DATE NOT NULL DEFAULT CURRENT_DATE 
); 

-- 9. VOLUNTEER_ASSIGNMENTS (many-to-many between volunteers and disasters) 
CREATE TABLE volunteer_assignments ( 
    volunteer_id INT NOT NULL REFERENCES volunteers(volunteer_id), 
    disaster_id  INT NOT NULL REFERENCES disasters(disaster_id), 
    role         VARCHAR(40) NOT NULL, 
    start_date   DATE NOT NULL DEFAULT CURRENT_DATE, 
    end_date     DATE, 
    PRIMARY KEY (volunteer_id, disaster_id), 
    CONSTRAINT chk_va_dates CHECK (end_date IS NULL OR end_date >= start_date) 
); 

 

-- 10. SHELTER_ROOMS (weak entity: identified by shelter_id + room_no) 
CREATE TABLE shelter_rooms ( 
    shelter_id      INT NOT NULL REFERENCES shelters(shelter_id) ON DELETE CASCADE, 
    room_no         INT NOT NULL CHECK (room_no > 0), 
    floor           INT NOT NULL DEFAULT 0, 
    room_capacity   INT NOT NULL CHECK (room_capacity > 0), 
    last_inspection DATE NOT NULL DEFAULT CURRENT_DATE, 
    PRIMARY KEY (shelter_id, room_no) 
); 