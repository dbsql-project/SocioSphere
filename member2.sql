CREATE DATABASE IF NOT EXISTS SocioSphere ;

use SocioSphere;

DROP TABLE IF EXISTS Report_log;
DROP TABLE IF EXISTS REPORT;


CREATE TABLE IF NOT EXISTS Report(
report_id VARCHAR(20) primary key,
report_type varchar(10) NOT NULL CHECK(report_type in ("issue","crime")),
society_id VARCHAR(20) NOT NULL ,
reported_by VARCHAR(30),
is_anonymous BOOLEAN NOT NULL default false,
assigned_to VARCHAR(30) DEFAULT NULL,
category VARCHAR(50) NOT NULL,
title VARCHAR(150) NOT NULL,
description TEXT ,
location VARCHAR(150),
image_URL VARCHAR(255),
severity VARCHAR(10) NOT NULL CHECK(severity IN ("Low" ,"Medium","High" ,"Critical")),
status VARCHAR(25) NOT NULL CHECK(status IN ("Open","Pending","Pending Dispatch","In Progress","Under Investigation","Resolved","Rejected","Closed")) DEFAULT("Open"),
upvotes INT NOT NULL DEFAULT 0 CHECK (upvotes>=0),
incident_time DATETIME ,
police_ref_no VARCHAR(40) UNIQUE ,
created_at DATETIME NOT NULL DEFAULT (NOW()),
updated_at DATETIME NOT NULL DEFAULT NOW(),
resolved_at DATETIME,
CONSTRAINT chk_anonymity CHECK(
(is_anonymous=TRUE AND reported_by IS NULL) 
OR (is_anonymous=FALSE AND reported_by IS NOT NULL)
),
CONSTRAINT chk_crime_fields CHECK(
(report_type="CRIME" AND incident_time IS NOT NULL) 
OR (report_type="ISSUE" AND incident_time IS NULL AND police_ref_no IS NULL)
),
-- Foreign Key Constraints
CONSTRAINT fk_report_society FOREIGN KEY (society_id) REFERENCES Societies (society_id),
CONSTRAINT fk_report_reporter FOREIGN KEY (reported_by) REFERENCES Users(user_id),
CONSTRAINT fk_report_assignee FOREIGN KEY (assigned_to) REFERENCES Users(user_id)
);


CREATE TABLE IF NOT EXISTS Report_Log(
log_id INT AUTO_INCREMENT PRIMARY KEY,
report_id VARCHAR(20) NOT NULL ,
old_status VARCHAR(25),
new_status VARCHAR(25) NOT NULL,
changed_by VARCHAR(30) ,
note VARCHAR(255),
changed_at DATETIME NOT NULL DEFAULT now(),
CONSTRAINT fk_log_report FOREIGN KEY (report_id)
 REFERENCES Report(report_id),
CONSTRAINT fk_log_user FOREIGN KEY (changed_by) REFERENCES Users(user_id)
);


-- TRIGGER 1 : if someone is chaning rejected/closed status ,this shows error
DELIMITER #
CREATE TRIGGER set_report_times 
Before UPDATE ON Report 
FOR EACH ROW 
BEGIN
if old.status IN ("Closed","Rejected") AND NEW.status<>OLD.status THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT ="The Issue/Crime is already closed !";
END IF;

SET new.updated_at=NOW();

if new.status IN ("Resolved","Closed") THEN
SET new.resolved_at=NOW();
ELSE SET new.resolved_at=NULL;
END IF;

END #

CREATE TRIGGER protect_log
Before UPDATE ON Report_Log 
FOR EACH ROW 
BEGIN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT="History is Not Editable";
END #

-- Procedures
CREATE PROCEDURE file_report(
    IN p_society_id VARCHAR(20),
    IN  p_user_id        VARCHAR(30),
    IN  p_report_type    VARCHAR(10),
    IN  p_category       VARCHAR(50),
    IN  p_title          VARCHAR(150),
    IN  p_description    TEXT,
    IN  p_location       VARCHAR(150),
    IN  p_severity       VARCHAR(10),
    IN  p_is_anonymous   BOOLEAN,
    IN  p_incident_time  DATETIME,
    OUT p_report_id      VARCHAR(20)
)
BEGIN
    DECLARE EXIT HANDLER for SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END ;

    REPEAT
        IF p_report_type = 'ISSUE' THEN
            SET p_report_id = CONCAT('ISSUE-', FLOOR(1000 + RAND() * 9000));
        ELSE
            SET p_report_id = CONCAT('CRM-', YEAR(NOW()), '-',
                                     FLOOR(10000 + RAND() * 90000));
        END IF;
    UNTIL NOT EXISTS (SELECT 1 FROM Report WHERE report_id = p_report_id)
    END REPEAT;

    
    IF p_is_anonymous THEN
        SET p_user_id = NULL;
    END IF;

    
    START TRANSACTION;

    INSERT INTO Report (report_id, report_type, society_id, reported_by,
                        is_anonymous, category, title, description,
                        location, severity, incident_time)
    VALUES (p_report_id, p_report_type, p_society_id, p_user_id,
            p_is_anonymous, p_category, p_title, p_description,
            p_location, p_severity, p_incident_time);

    INSERT INTO Report_Log(report_id,old_status,new_status,changed_by,note)
    VALUES (p_report_id, NULL, 'Open', p_user_id, 'Report filed');

    COMMIT;
END #


CREATE PROCEDURE update_report_status(
    IN p_report_id VARCHAR(20),
    IN p_authority_id VARCHAR(30),
    IN p_new_status VARCHAR(25),
    IN p_note VARCHAR(255)
)
BEGIN
    DECLARE old_status varchar(25) DEFAULT (select status from Report where report_id=p_report_id);
    if (select count(*) from Report where report_id=p_report_id)<1 THEN
    SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT="Report does not exist !";
    END IF ;
    if (select count(*) from Users where user_id=p_authority_id)<1 THEN
    SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT="User doesn't exist!";
    END IF;
    if (select report_type from Report where report_id=p_report_id)="Issue" THEN
        if  p_new_status NOT IN ("Open","Pending","Pending Dispatch","In Progress","Resolved","Rejected","Closed") THEN
        SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT="Not Correct Status for Issue Report";
        END IF ;
    ELSEIF p_new_status NOT IN ("Open","Pending","Under Investigation","In Progress","Resolved","Closed") THEN
    SIGNAL SQLSTATE "45000" SET MESSAGE_TEXT="Incorrect Status for Crime Report";
    END IF;
    START TRANSACTION;
    
    UPDATE REPORT 
    set status=p_new_status ,assigned_to=COALESCE(assigned_to,p_authority_id)
    WHERE report_id=p_report_id;

    INSERT INTO Report_Log(report_id,old_status,new_status,changed_by,note)
     values(p_report_id,old_status,p_new_status,p_authority_id,p_note);

    COMMIT;
END #

DELIMITER ;

-- Views
CREATE VIEW open_reports as
select r.report_id,r.report_type,r.title,r.severity,r.status,u1.name as reporter_name,u2.name as assignee_name, DATEDIFF(NOW(),r.created_at) as days_open
from
(Report r LEFT JOIN Users u1 on u1.user_id=r.reported_by) LEFT JOIN Users u2 on u2.user_id=r.assigned_to
WHERE r.status NOT IN ("Resolved","Rejected","Closed")
ORDER BY FIELD(r.severity,"Critical","High","Medium","Low"),
r.created_at;
-- This field here is used to sort by Column preference

CREATE VIEW report_history as
select r.report_id ,r.title,r.report_type,l.old_status,l.new_status,l.changed_by,l.note,l.changed_at from
Report_log l LEFT JOIN REPORT r on 
l.report_id=r.report_id
ORDER BY report_id,changed_at;



-- Direct INSERT (7 older reports)

START TRANSACTION;

INSERT INTO Report
(report_id, report_type, society_id, reported_by, is_anonymous, assigned_to,
 category, title, description, location, image_URL, severity, status, upvotes,
 incident_time, police_ref_no, created_at, updated_at, resolved_at)
VALUES
('ISSUE-101', 'ISSUE', 'GC-101', 'gc-res-2', FALSE, 'gc-admin-1',
 'Maintenance', 'Lift not working in Block A', 'The lift stops between floors and the door does not open.',
 'Block A Lift', '/uploads/reports/issue-101.jpg', 'High', 'Resolved', 11,
 NULL, NULL, '2026-11-27 08:15:00', '2026-12-01 17:30:00', '2026-12-01 17:30:00'),

('ISSUE-102', 'ISSUE', 'SN-202', 'sn-res-1', FALSE, 'sn-admin-1',
 'Water Supply', 'Low water pressure in Block B', 'Very low pressure on the third floor every morning.',
 'Block B', NULL, 'Medium', 'In Progress', 6,
 NULL, NULL, '2026-12-04 07:40:00', '2026-12-06 11:00:00', NULL),

('ISSUE-103', 'ISSUE', 'DV-303', 'dv-res-3', FALSE, 'dv-admin-1',
 'Electricity', 'Street lights off near Block A', 'Three street lights have been off for a week.',
 'Block A Walkway', '/uploads/reports/issue-103.jpg', 'Medium', 'Closed', 9,
 NULL, NULL, '2026-10-18 20:05:00', '2026-10-25 10:00:00', '2026-10-25 10:00:00'),

('ISSUE-104', 'ISSUE', 'RV-505', 'rv-res-2', FALSE, 'rv-admin-1',
 'Parking', 'Request for a reserved parking slot', 'Asking for a personal reserved slot near the gate.',
 'Main Gate Parking', NULL, 'Low', 'Rejected', 1,
 NULL, NULL, '2026-11-09 18:20:00', '2026-11-11 09:30:00', NULL),

('CRM-2026-00001', 'CRIME', 'GC-101', 'gc-res-1', FALSE, 'gc-admin-2',
 'Theft', 'Bicycle stolen from parking', 'Red mountain bicycle taken from the parking area overnight.',
 'Block B Parking', '/uploads/reports/crm-00001.jpg', 'High', 'Under Investigation', 14,
 '2026-11-29 23:30:00', 'FIR-GC-2026-0142', '2026-11-30 07:10:00', '2026-12-02 16:45:00', NULL),

('CRM-2026-00002', 'CRIME', 'PP-404', NULL, TRUE, 'pp-admin-1',
 'Vandalism', 'Park benches damaged', 'Two benches were broken and the wall was spray painted.',
 'Central Park', '/uploads/reports/crm-00002.jpg', 'Medium', 'Resolved', 5,
 '2026-11-14 22:00:00', NULL, '2026-11-15 06:50:00', '2026-11-20 14:00:00', '2026-11-20 14:00:00'),

('CRM-2026-00003', 'CRIME', 'SL-707', 'sl-res-2', FALSE, NULL,
 'Trespassing', 'Unknown person entering Tower 2', 'A stranger followed residents in and roamed the floors.',
 'Tower 2 Entrance', NULL, 'High', 'Open', 3,
 '2026-12-09 21:15:00', NULL, '2026-12-09 21:40:00', '2026-12-09 21:40:00', NULL);

INSERT INTO Report_Log (report_id, old_status, new_status, changed_by, note, changed_at)
VALUES
('ISSUE-101', NULL,          'Open',                'gc-res-2',   'Report filed',                       '2026-11-27 08:15:00'),
('ISSUE-101', 'Open',        'In Progress',         'gc-admin-1', 'Lift technician called',             '2026-11-27 10:00:00'),
('ISSUE-101', 'In Progress', 'Resolved',            'gc-admin-1', 'Lift repaired and tested',           '2026-12-01 17:30:00'),

('ISSUE-102', NULL,          'Open',                'sn-res-1',   'Report filed',                       '2026-12-04 07:40:00'),
('ISSUE-102', 'Open',        'In Progress',         'sn-admin-1', 'Plumber checking the supply line',   '2026-12-06 11:00:00'),

('ISSUE-103', NULL,          'Open',                'dv-res-3',   'Report filed',                       '2026-10-18 20:05:00'),
('ISSUE-103', 'Open',        'In Progress',         'dv-admin-1', 'Electrician assigned',               '2026-10-19 09:30:00'),
('ISSUE-103', 'In Progress', 'Resolved',            'dv-admin-1', 'Bulbs and wiring replaced',          '2026-10-22 16:00:00'),
('ISSUE-103', 'Resolved',    'Closed',              'dv-admin-1', 'Confirmed by resident',              '2026-10-25 10:00:00'),

('ISSUE-104', NULL,          'Open',                'rv-res-2',   'Report filed',                       '2026-11-09 18:20:00'),
('ISSUE-104', 'Open',        'Rejected',            'rv-admin-1', 'Parking slots are not reserved',     '2026-11-11 09:30:00'),

('CRM-2026-00001', NULL,     'Open',                'gc-res-1',   'Report filed',                       '2026-11-30 07:10:00'),
('CRM-2026-00001', 'Open',   'Under Investigation', 'gc-admin-2', 'FIR registered, checking footage',   '2026-12-02 16:45:00'),

('CRM-2026-00002', NULL,     'Open',                NULL,         'Report filed',                       '2026-11-15 06:50:00'),
('CRM-2026-00002', 'Open',   'Under Investigation', 'pp-admin-1', 'Guards questioned',                  '2026-11-16 12:00:00'),
('CRM-2026-00002', 'Under Investigation', 'Resolved', 'pp-admin-1', 'Culprits identified, damage paid', '2026-11-20 14:00:00'),

('CRM-2026-00003', NULL,     'Open',                'sl-res-2',   'Report filed',                       '2026-12-09 21:40:00');

COMMIT;


-- ---------------------------------------------------------------------
-- PART B: Procedures (8 new reports)
-- file_report(society, user, type, category, title, description,
--             location, severity, is_anonymous, incident_time, OUT id)
-- ---------------------------------------------------------------------
CALL file_report('GC-101', 'gc-res-11', 'ISSUE', 'Drainage', 'Blocked drain near Block A',
    'Water is collecting near the entrance after washing.', 'Block A Entrance', 'High', FALSE, NULL, @r1);

CALL file_report('GC-101', 'gc-res-5', 'ISSUE', 'Sanitation', 'Garbage not collected',
    'Bins in Block C have not been emptied for three days.', 'Block C', 'Medium', FALSE, NULL, @r2);

CALL file_report('SN-202', 'sn-res-4', 'ISSUE', 'Security', 'Main gate lock broken',
    'The gate cannot be locked at night.', 'Main Gate', 'Critical', FALSE, NULL, @r3);

CALL file_report('DV-303', 'dv-res-6', 'ISSUE', 'Water Supply', 'Water tank overflowing',
    'The overhead tank overflows every evening.', 'Block D Terrace', 'Medium', FALSE, NULL, @r4);

-- anonymous: the user id passed here is discarded by the procedure
CALL file_report('RV-505', 'rv-res-3', 'ISSUE', 'Noise', 'Loud music late at night',
    'Music is played past midnight on weekends.', 'Block B', 'Low', TRUE, NULL, @r5);

CALL file_report('NP-808', 'np-res-2', 'CRIME', 'Theft', 'Parcel stolen from doorstep',
    'A delivered parcel went missing within an hour.', 'House 24', 'Medium', FALSE, '2026-12-11 15:20:00', @r6);

CALL file_report('AV-909', 'av-res-2', 'CRIME', 'Burglary', 'Break-in attempt at Flat 505',
    'Front door lock was found damaged in the morning.', 'Block A, Flat 505', 'Critical', FALSE, '2026-12-12 02:30:00', @r7);

CALL file_report('GR-606', 'gr-res-1', 'CRIME', 'Harassment', 'Threatening behaviour in parking',
    'A visitor shouted threats over a parking space.', 'Block C Parking', 'High', TRUE, '2026-12-10 19:00:00', @r8);

-- update_report_status(report_id, authority_id, new_status, note)
CALL update_report_status(@r1, 'gc-admin-1', 'In Progress',      'Cleaning staff assigned');

CALL update_report_status(@r2, 'gc-admin-2', 'In Progress',      'Contractor informed');
CALL update_report_status(@r2, 'gc-admin-2', 'Resolved',         'Bins emptied');

CALL update_report_status(@r3, 'sn-admin-2', 'Pending Dispatch', 'Locksmith requested');

CALL update_report_status(@r4, 'dv-admin-2', 'In Progress',      'Float valve being replaced');
CALL update_report_status(@r4, 'dv-admin-2', 'Resolved',         'Float valve replaced');
CALL update_report_status(@r4, 'dv-admin-2', 'Closed',           'No overflow since repair');

CALL update_report_status(@r7, 'av-admin-1', 'Under Investigation', 'Police informed');

-- police reference number received for the burglary report
UPDATE Report SET police_ref_no = 'FIR-AV-2026-0087' WHERE report_id = @r7;


-- CHECK THE DATA
SELECT * FROM Report ORDER BY created_at;
SELECT * FROM open_reports;
SELECT * FROM report_history;

