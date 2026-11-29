
# Backup and Restore

## Overview

The database is backed up using the MySQL mysqldump utility.

The backup contains the college_internship_tracker database
and its tables, data, views, triggers, and routines.

Database user accounts and their passwords are not included
in this database backup.

## Creating a Backup

Create a backup directory:

mkdir -p backups

Create a database backup:

sudo mysqldump --databases college_internship_tracker \
--add-drop-database --routines --triggers \
> backups/college_internship_tracker_backup.sql

The backup file should be stored securely and should not
be committed to GitHub.

## Restoring the Database

To restore the original database from the backup:

sudo mysql < backups/college_internship_tracker_backup.sql

The backup includes instructions to drop and recreate the
database. This replaces the existing database with the
backup's contents.

## Testing Recovery

A separate test database can be created from the backup
to verify that the backup is usable without replacing
the original database.

After restoring, the tables can be checked using:

SHOW TABLES;

The database can also be checked by running SELECT queries
against the restored tables.

## Recovery Notes

Database users and privileges should be recreated using
sql/08_security.sql after a database recovery.

The backup should be kept in a secure location and
updated regularly.
