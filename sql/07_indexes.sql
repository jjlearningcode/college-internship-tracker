
USE college_internship_tracker;

-- Find applications by status and application date
CREATE INDEX idx_applications_status_date
ON APPLICATIONS(status_id, application_date);

-- Find internship positions by application deadline
CREATE INDEX idx_positions_deadline
ON POSITIONS(application_deadline);

-- Find interviews by date and interview status
CREATE INDEX idx_interviews_date_status
ON INTERVIEWS(interview_date, interview_status);
