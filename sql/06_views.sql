
USE college_internship_tracker;

-- View 1: Application overview
CREATE OR REPLACE VIEW application_overview AS
SELECT
    s.student_id,
    s.student_name,
    s.email,
    c.company_name,
    p.position_title,
    a.application_date,
    ast.status_name
FROM APPLICATIONS a
JOIN STUDENTS s
    ON a.student_id = s.student_id
JOIN POSITIONS p
    ON a.position_id = p.position_id
JOIN COMPANIES c
    ON p.company_id = c.company_id
JOIN APPLICATION_STATUS ast
    ON a.status_id = ast.status_id;

-- View 2: Interview schedule
CREATE OR REPLACE VIEW interview_schedule AS
SELECT
    i.interview_id,
    s.student_name,
    c.company_name,
    p.position_title,
    i.interview_date,
    i.interview_type,
    i.interview_status,
    i.interview_location
FROM INTERVIEWS i
JOIN APPLICATIONS a
    ON i.application_id = a.application_id
JOIN STUDENTS s
    ON a.student_id = s.student_id
JOIN POSITIONS p
    ON a.position_id = p.position_id
JOIN COMPANIES c
    ON p.company_id = c.company_id;
