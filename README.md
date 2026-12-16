# Disaster Management System

A relational database system developed using **PostgreSQL and Supabase** to organize and manage disaster response operations. The system models natural and industrial disasters, affected victims, emergency shelters, hospitals, rescue teams, volunteer assignments, and relief supply deliveries.


\


---

## Table of Contents

- [Project Overview](#project-overview)
- [Objectives](#objectives)
- [Features](#features)
- [System Architecture](#system-architecture)
- [Database Design](#database-design)
- [Entity-Relationship Diagram](#entity-relationship-diagram)
- [Technologies Used](#technologies-used)
- [Project Structure](#project-structure)
- [Installation and Setup](#installation-and-setup)
- [Usage Instructions](#usage-instructions)
- [Team Members](#team-members)
- [Project Status](#project-status)

## Project Overview

The **Disaster Management System** is a database-centered project designed to organize information and support data management related to disaster response operations.

It provides a structured relational database for managing disaster events, affected individuals, emergency shelters, hospitals, rescue teams, volunteers, and relief supplies.

The database consists of ten relational tables:

| Table                   | Description                                        |
| ----------------------- | -------------------------------------------------- |
| `locations`             | Stores geographic location information.            |
| `disasters`             | Records natural and industrial disaster events.    |
| `shelters`              | Stores emergency shelter information and capacity. |
| `shelter_rooms`         | Manages individual rooms within shelters.          |
| `hospitals`             | Stores hospital information.                       |
| `victims`               | Records individuals affected by disasters.         |
| `rescue_teams`          | Stores rescue team and deployment information.     |
| `relief_supplies`       | Tracks relief supply quantities and deliveries.    |
| `volunteers`            | Stores volunteer information.                      |
| `volunteer_assignments` | Records volunteer assignments to disasters.        |

All sample records are synthetic project data.

## Objectives

- Centralize disaster response information in a relational database.
- Maintain data consistency through primary keys, foreign keys, and integrity constraints.
- Represent relationships between disasters, victims, shelters, hospitals, rescue teams, and volunteers.
- Manage shelter capacity and room information.
- Track relief supply deliveries and expiration dates.
- Support operational and analytical reporting through SQL queries.
- Apply relational database concepts to a practical disaster management scenario.

## Features

### Disaster and Location Management

- Record different types of disasters.
- Track disaster severity and status.
- Store disaster start and end dates.
- Associate disaster events with geographic locations.

### Victim Management

- Register individuals affected by disasters.
- Track victim information and injury status.
- Associate victims with hospitals and shelters where applicable.

### Shelter Management

- Store emergency shelter information.
- Track shelter capacity and occupancy.
- Manage individual rooms, room capacities, and inspection dates.

### Hospital Management

- Maintain hospital records.
- Associate victims with hospitals for medical care tracking.

### Rescue Team Management

- Store rescue team information.
- Track deployment and return dates.
- Support different rescue team specializations.

### Volunteer Management

- Maintain volunteer records.
- Assign volunteers to different disasters.
- Track volunteer roles and assignment periods.

### Relief Supply Management

- Track relief supply categories and quantities.
- Record delivery and expiration dates.
- Associate supplies with disaster and shelter destinations.

### SQL Queries and Analysis

The project includes 24 analytical SQL queries covering:

- Disaster severity ranking.
- Victim and injury statistics.
- Shelter capacity and occupancy.
- Hospital patient counts.
- Volunteer assignments and durations.
- Relief supply tracking and expiration.
- Room inspection information.
- Data filtering, joins, subqueries, aggregations, and window functions.

## System Architecture

The project follows a database-centered architecture using Supabase and PostgreSQL.

```text
+--------------------------------------+
|          Supabase Platform           |
|                                      |
|              SQL Editor              |
+-------------------+------------------+
                    |
                    v
+--------------------------------------+
|          PostgreSQL Database         |
|                                      |
|  - 10 Relational Tables              |
|  - Primary and Foreign Keys          |
|  - Integrity Constraints             |
|  - Relationships                     |
|  - Database Specialization           |
+-------------------+------------------+
                    |
                    v
+--------------------------------------+
|            SQL Operations            |
|                                      |
|  - Database Creation                 |
|  - Data Insertion                    |
|  - Data Retrieval                    |
|  - Joins and Subqueries              |
|  - Aggregations and Analysis         |
+--------------------------------------+
```

## Database Design

The database is designed using relational database principles to maintain data consistency and represent real-world disaster response relationships.

The implementation includes:

- Primary keys and foreign keys.
- Unique constraints.
- NOT NULL constraints.
- CHECK constraints.
- DEFAULT values.
- Composite keys.
- Many-to-many relationships.
- Weak entity representation.
- ISA specialization.

The `volunteer_assignments` table represents the relationship between volunteers and disasters, allowing volunteers to be assigned to multiple disaster events.

The `shelter_rooms` table represents rooms belonging to individual shelters.

## Entity-Relationship Diagram

The following diagram illustrates the database entities, attributes, and relationships.

![Disaster Management System ER Diagram](er_diagram_10_tables.png)

## Technologies Used

| Technology | Purpose                                         |
| ---------- | ----------------------------------------------- |
| PostgreSQL | Relational database management                  |
| Supabase   | Hosted PostgreSQL platform                      |
| SQL        | Database definition, manipulation, and querying |
| GitHub     | Version control and team collaboration          |

## Project Structure

```text
disaster-management-system/
│
├── database/
│   ├── schema.sql
│   ├── 01_ddl.sql
│   ├── 02_dml.sql
│   └── 03_queries.sql
│
├── er_diagram_10_tables.png
│
└── README.md
```

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/saraoussoussou1/disaster-management-system.git
```

### 2. Open the Project

```bash
cd disaster-management-system
```

### 3. Set Up Supabase

1. Create a Supabase account or sign in.
2. Create a new Supabase project.
3. Open the project's SQL Editor.
4. Prepare the database using the provided SQL scripts.

### 4. Execute the SQL Scripts

Run the scripts in the following order:

| Script           | Description                                            |
| ---------------- | ------------------------------------------------------ |
| `01_ddl.sql`     | Creates database tables and constraints.               |
| `02_dml.sql`     | Inserts sample records and performs data manipulation. |
| `03_queries.sql` | Executes analytical SQL queries.                       |

**Note:** If `schema.sql` contains the same table creation statements as `01_ddl.sql`, use it as an alternative schema export rather than executing both on an already-created database.

## Usage Instructions

After setting up the database:

1. Open the Supabase SQL Editor.
2. Execute the required SQL scripts in order.
3. Explore the created database tables.
4. Run the provided SQL queries.
5. Review the query results to analyze disaster response information.

## Team Members

- **Sara Oussoussou**
- **Amr Hani Qaid Mohammed**
- DANA ELFATIH GribLL

## Project Status

**Academic Team Project**

The project focuses on relational database design, SQL implementation, data integrity, and disaster response data management.

---

**GitHub Repository:** [Disaster Management System](https://github.com/saraoussoussou1/disaster-management-system)
