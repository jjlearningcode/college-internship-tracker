# College Internship Application Tracker

## Project Overview

The College Internship Application Tracker is a MySQL database project designed to help college students organize and manage their internship applications.

The database stores information about students, companies, internship opportunities, applications, and interviews. It provides a structured way to track application progress and manage internship-related information.

## Project Objectives

- Organize student information.
- Store company and internship opportunity details.
- Track internship applications and their statuses.
- Manage interview schedules.
- Use SQL queries to retrieve and analyze information.
- Apply database security and performance practices.

## Database Features

The database contains seven main tables:

1. **STUDENTS** – Stores student information.
2. **COMPANIES** – Stores company information.
3. **INTERNSHIP_TYPE** – Stores internship categories.
4. **APPLICATION_STATUS** – Stores application status options.
5. **POSITIONS** – Stores available internship positions.
6. **APPLICATIONS** – Tracks student applications.
7. **INTERVIEWS** – Stores interview information.

Additional database features include:

- Primary keys and foreign keys.
- Unique constraints and referential integrity.
- Sample data for testing.
- SQL queries, joins, subqueries, and aggregate functions.
- Views for organizing frequently accessed information.
- Indexes for improving query performance.
- Database user accounts and role-based permissions.

## Project Milestones (1–8)

The project was developed through eight milestones. Each milestone represents a stage of the database project's development.

| Milestone | Work Completed | Date |
|---|---|---|
| Milestone 1 | Created the initial project repository and submitted the project proposal. | September 22, 2026 |
| Milestone 2 | Developed database requirements, business rules, and the conceptual entity relationship diagram (ERD). | October 6, 2026 |
| Milestone 3 | Created the logical database schema, logical ERD, and data dictionary. | October 20, 2026 |
| Milestone 4 | Completed database normalization and integrity documentation. | November 9, 2026 |
| Milestone 5 | Implemented the database, seven tables, primary keys, foreign keys, and constraints. | November 14, 2026 |
| Milestone 6 | Added sample data and developed SQL queries to retrieve, filter, join, and analyze database information. | November 19, 2026 |
| Milestone 7 | Implemented database views, indexes, security roles, user permissions, and performance documentation. | November 29, 2026 |
| Milestone 8 | Finalized project documentation, automated setup and reset scripts, repository organization, and installation installations for reproducible deployment. | December 3, 2026 |

## Project Structure

```text
college-internship-tracker/
├── docs/
│   ├── backup_restore.md
│   ├── business_rules.md
│   ├── conceptual1_erd.png
│   ├── data_dictionary.md
│   ├── integrity_rules.md
│   ├── logical_erd.dot
│   ├── logical_erd.png
│   ├── logical_schema.md
│   ├── normalization.md
│   ├── performance.md
│   ├── proposal.md
│   ├── requirements.md
│   └── security.md
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_constraints.sql
│   ├── 04_seed_data.sql
│   ├── 05_queries.sql
│   ├── 06_views.sql
│   ├── 07_indexes.sql
│   └── 08_security.sql
├── scripts/
│   ├── setup.sh
│   └── reset.sh
├── .gitignore
├── LICENSE
└── README.md
```

The `backups/` directory is maintained locally and excluded from Git to prevent database backup files from being committed to the repository.

## Requirements

To install and run this project, you need:

- Ubuntu Linux
- MySQL Server 8.0 or later
- Git
- Bash

## Installation and Setup

Follow these instructions to install the project on an Ubuntu system.

### 1. Update the system

```bash
sudo apt update
```

### 2. Install MySQL Server and Git

```bash
sudo apt install mysql-server git -y
```

### 3. Start MySQL

```bash
sudo systemctl start mysql
```

### 4. Clone the repository

```bash
git clone https://github.com/jjlearningcode/college-internship-tracker.git
```

### 5. Navigate into the project directory

```bash
cd college-internship-tracker
```

### 6. Make the setup script executable

```bash
chmod +x scripts/setup.sh
```

### 7. Run the setup script

```bash
./scripts/setup.sh
```

The setup script automatically runs the SQL files in the correct order to create and configure the database.

**Important setup information:**

- The setup script requires administrator access through `sudo`.
- The script checks that MySQL is installed and running.
- The script checks whether the database already exists to prevent accidental overwriting.
- The script creates the database, tables, constraints, sample data, views, indexes, and database users.
- The security script generates random passwords for database accounts. Save these passwords securely when they are displayed.
- Do not share or commit database credentials.

## Running SQL Queries

The `sql/05_queries.sql` file contains demonstration queries for exploring the database.

To run the queries:

```bash
sudo mysql < sql/05_queries.sql
```

These queries demonstrate:

- Retrieving student records.
- Filtering students by major.
- Viewing internship positions.
- Joining multiple tables.
- Counting internship positions.
- Finding application activity.
- Using aggregate functions and subqueries.

## Database Views

The project includes two database views:

- `application_overview`
- `interview_schedule`

These views organize related information from multiple tables to make retrieving application and interview information easier.

## Database Security

The project includes a security configuration script:

`sql/08_security.sql`

It creates two database accounts:

- `database_admin` – Has administrative privileges for the project database.
- `reporting_user` – Has read-only access to the application and interview views.

Randomly generated passwords are used for the accounts. Credentials should be stored securely and never committed to the repository.

For additional information, see `docs/security.md`.

## Database Performance

The project includes indexes to improve query performance:

- `idx_applications_status_date`
- `idx_positions_deadline`
- `idx_interviews_date_status`

For additional information, see `docs/performance.md`.

## Backup and Restore

The project includes backup and restoration documentation in:

`docs/backup_restore.md`

Database backups are stored locally in the `backups/` directory. This directory is excluded from Git to prevent database backup files from being committed to the repository.

## Resetting the Database

A reset script is included for rebuilding the database when necessary.

Run:

```bash
./scripts/reset.sh
```

**WARNING:** This script permanently deletes the `college_internship_tracker` database. Only use it when you intentionally want to remove the existing database.

After resetting, you can rebuild the database by running:

```bash
./scripts/setup.sh
```

## Documentation

Additional project documentation is available in the `docs/` directory:

- `proposal.md` – Project proposal.
- `requirements.md` – Database requirements.
- `business_rules.md` – Business rules.
- `data_dictionary.md` – Table and column descriptions.
- `normalization.md` – Database normalization.
- `integrity_rules.md` – Data integrity rules.
- `logical_schema.md` – Logical database schema.
- `conceptual1_erd.png` – Conceptual entity relationship diagram.
- `logical_erd.png` – Logical entity relationship diagram.
- `logical_erd.dot` – Graphviz source for the logical ERD.
- `security.md` – Database security documentation.
- `performance.md` – Database performance documentation.
- `backup_restore.md` – Database backup and restoration instructions.

## Technologies Used

- MySQL 8.0
- SQL
- Ubuntu Linux
- Bash
- Git and GitHub

## Project Status

The College Internship Application Tracker includes database creation, table design, constraints, sample data, SQL queries, views, indexes, security configuration, backup and restoration documentation, and automated setup and reset scripts.

The final milestone focuses on making the project reproducible so that another user can clone the repository and recreate the database on a compatible Ubuntu system.

## AI Disclosure

AI tools were used as a learning and development aid during parts of this project. The database design, implementation, testing, and final review were completed as part of the project development process.
