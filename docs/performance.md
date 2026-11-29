
# Database Performance

## Overview

Indexes were created to improve the performance of
frequently searched columns in the College Internship Tracker.

## Indexes

### idx_applications_status_date

This index contains status_id and application_date
in the APPLICATIONS table.

It helps search applications by status and date.

### idx_positions_deadline

This index contains application_deadline in the POSITIONS
table.

It helps search for internship positions with upcoming
application deadlines.

### idx_interviews_date_status

This index contains interview_date and interview_status
in the INTERVIEWS table.

It helps search for interviews by date and status.

## Query Performance

The EXPLAIN statement was used to examine how MySQL
plans to execute SELECT queries.

EXPLAIN can show whether an index may be used, the
estimated number of rows examined, and the access type.

## Conclusion

Indexes can reduce the amount of data MySQL needs to
search. However, indexes also require storage and can
increase the work required when inserting or updating
records. Indexes should be created for useful search
patterns rather than every column.
