
USE college_internship_tracker;

-- Create a database administrator account
CREATE USER IF NOT EXISTS
'database_admin'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

-- Create a reporting account
CREATE USER IF NOT EXISTS
'reporting_user'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

-- Give the administrator full privileges
-- on this project database only
GRANT ALL PRIVILEGES
ON college_internship_tracker.*
TO 'database_admin'@'localhost';

-- Allow the reporting user to read the views
GRANT SELECT
ON college_internship_tracker.application_overview
TO 'reporting_user'@'localhost';

GRANT SELECT
ON college_internship_tracker.interview_schedule
TO 'reporting_user'@'localhost';

-- Display the privileges for verification
SHOW GRANTS FOR 'database_admin'@'localhost';

SHOW GRANTS FOR 'reporting_user'@'localhost';
