-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.locations (
  location_id integer NOT NULL DEFAULT nextval('locations_location_id_seq'::regclass),
  city character varying NOT NULL,
  district character varying NOT NULL,
  region character varying NOT NULL,
  CONSTRAINT locations_pkey PRIMARY KEY (location_id)
);
CREATE TABLE public.disasters (
  disaster_id integer NOT NULL DEFAULT nextval('disasters_disaster_id_seq'::regclass),
  name character varying NOT NULL,
  disaster_type character varying NOT NULL CHECK (disaster_type::text = ANY (ARRAY['earthquake'::character varying, 'flood'::character varying, 'wildfire'::character varying, 'storm'::character varying, 'landslide'::character varying, 'industrial_accident'::character varying]::text[])),
  location_id integer NOT NULL,
  start_date date NOT NULL DEFAULT CURRENT_DATE,
  end_date date,
  severity_level integer NOT NULL CHECK (severity_level >= 1 AND severity_level <= 5),
  status character varying NOT NULL DEFAULT 'active'::character varying CHECK (status::text = ANY (ARRAY['active'::character varying, 'contained'::character varying, 'resolved'::character varying]::text[])),
  CONSTRAINT disasters_pkey PRIMARY KEY (disaster_id),
  CONSTRAINT disasters_location_id_fkey FOREIGN KEY (location_id) REFERENCES public.locations(location_id)
);
CREATE TABLE public.shelters (
  shelter_id integer NOT NULL DEFAULT nextval('shelters_shelter_id_seq'::regclass),
  name character varying NOT NULL,
  location_id integer NOT NULL,
  capacity integer NOT NULL CHECK (capacity > 0),
  current_occupancy integer NOT NULL DEFAULT 0 CHECK (current_occupancy >= 0),
  opening_date date NOT NULL DEFAULT CURRENT_DATE,
  CONSTRAINT shelters_pkey PRIMARY KEY (shelter_id),
  CONSTRAINT shelters_location_id_fkey FOREIGN KEY (location_id) REFERENCES public.locations(location_id)
);
CREATE TABLE public.victims (
  victim_id integer NOT NULL DEFAULT nextval('victims_victim_id_seq'::regclass),
  first_name character varying NOT NULL,
  last_name character varying NOT NULL,
  birth_date date NOT NULL CHECK (birth_date <= CURRENT_DATE),
  gender character NOT NULL CHECK (gender = ANY (ARRAY['F'::bpchar, 'M'::bpchar])),
  injury_status character varying NOT NULL DEFAULT 'unknown'::character varying CHECK (injury_status::text = ANY (ARRAY['unharmed'::character varying, 'minor'::character varying, 'serious'::character varying, 'critical'::character varying, 'missing'::character varying, 'unknown'::character varying]::text[])),
  disaster_id integer NOT NULL,
  shelter_id integer,
  registered_date date NOT NULL DEFAULT CURRENT_DATE,
  hospital_id integer,
  CONSTRAINT victims_pkey PRIMARY KEY (victim_id),
  CONSTRAINT victims_disaster_id_fkey FOREIGN KEY (disaster_id) REFERENCES public.disasters(disaster_id),
  CONSTRAINT victims_shelter_id_fkey FOREIGN KEY (shelter_id) REFERENCES public.shelters(shelter_id),
  CONSTRAINT victims_hospital_id_fkey FOREIGN KEY (hospital_id) REFERENCES public.hospitals(hospital_id)
);
CREATE TABLE public.rescue_teams (
  team_id integer NOT NULL DEFAULT nextval('rescue_teams_team_id_seq'::regclass),
  team_name character varying NOT NULL,
  team_type character varying NOT NULL CHECK (team_type::text = ANY (ARRAY['medical'::character varying, 'fire'::character varying, 'search_rescue'::character varying, 'military'::character varying, 'logistics'::character varying]::text[])),
  member_count integer NOT NULL CHECK (member_count > 0),
  disaster_id integer NOT NULL,
  deployment_date date NOT NULL DEFAULT CURRENT_DATE,
  return_date date,
  doctors_count integer CHECK (doctors_count >= 0),
  fire_trucks integer CHECK (fire_trucks >= 0),
  search_dogs integer CHECK (search_dogs >= 0),
  CONSTRAINT rescue_teams_pkey PRIMARY KEY (team_id),
  CONSTRAINT rescue_teams_disaster_id_fkey FOREIGN KEY (disaster_id) REFERENCES public.disasters(disaster_id)
);
CREATE TABLE public.relief_supplies (
  supply_id integer NOT NULL DEFAULT nextval('relief_supplies_supply_id_seq'::regclass),
  item_name character varying NOT NULL,
  category character varying NOT NULL CHECK (category::text = ANY (ARRAY['food'::character varying, 'water'::character varying, 'medical'::character varying, 'shelter'::character varying, 'clothing'::character varying, 'fuel'::character varying]::text[])),
  quantity numeric NOT NULL CHECK (quantity > 0::numeric),
  disaster_id integer NOT NULL,
  shelter_id integer NOT NULL,
  delivery_date date NOT NULL DEFAULT CURRENT_DATE,
  expiry_date date,
  CONSTRAINT relief_supplies_pkey PRIMARY KEY (supply_id),
  CONSTRAINT relief_supplies_disaster_id_fkey FOREIGN KEY (disaster_id) REFERENCES public.disasters(disaster_id),
  CONSTRAINT relief_supplies_shelter_id_fkey FOREIGN KEY (shelter_id) REFERENCES public.shelters(shelter_id)
);
CREATE TABLE public.hospitals (
  hospital_id integer NOT NULL DEFAULT nextval('hospitals_hospital_id_seq'::regclass),
  name character varying NOT NULL,
  city character varying NOT NULL,
  bed_capacity integer NOT NULL CHECK (bed_capacity > 0),
  opening_date date NOT NULL DEFAULT CURRENT_DATE,
  CONSTRAINT hospitals_pkey PRIMARY KEY (hospital_id)
);
CREATE TABLE public.volunteers (
  volunteer_id integer NOT NULL DEFAULT nextval('volunteers_volunteer_id_seq'::regclass),
  first_name character varying NOT NULL,
  last_name character varying NOT NULL,
  skill character varying NOT NULL CHECK (skill::text = ANY (ARRAY['medical'::character varying, 'search'::character varying, 'logistics'::character varying, 'translation'::character varying, 'driving'::character varying, 'cooking'::character varying]::text[])),
  phone character varying,
  registered_date date NOT NULL DEFAULT CURRENT_DATE,
  CONSTRAINT volunteers_pkey PRIMARY KEY (volunteer_id)
);
CREATE TABLE public.volunteer_assignments (
  volunteer_id integer NOT NULL,
  disaster_id integer NOT NULL,
  role character varying NOT NULL,
  start_date date NOT NULL DEFAULT CURRENT_DATE,
  end_date date,
  CONSTRAINT volunteer_assignments_pkey PRIMARY KEY (volunteer_id, disaster_id),
  CONSTRAINT volunteer_assignments_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteers(volunteer_id),
  CONSTRAINT volunteer_assignments_disaster_id_fkey FOREIGN KEY (disaster_id) REFERENCES public.disasters(disaster_id)
);
CREATE TABLE public.shelter_rooms (
  shelter_id integer NOT NULL,
  room_no integer NOT NULL CHECK (room_no > 0),
  floor integer NOT NULL DEFAULT 0,
  room_capacity integer NOT NULL CHECK (room_capacity > 0),
  last_inspection date NOT NULL DEFAULT CURRENT_DATE,
  CONSTRAINT shelter_rooms_pkey PRIMARY KEY (shelter_id, room_no),
  CONSTRAINT shelter_rooms_shelter_id_fkey FOREIGN KEY (shelter_id) REFERENCES public.shelters(shelter_id)
);
