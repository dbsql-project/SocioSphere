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

-- DELETE FROM Report where report_id LIKE "*";


/*
INSERT INTO Report (report_id, report_type, society_id, reported_by, category, title, severity)
VALUES ('ISSUE-101','ISSUE','GC-101','gc-res-1','Drainage','Blocked drain','High');

INSERT INTO Report (report_id, report_type, society_id, reported_by, category, title, severity)
VALUES ('CRM-2026-00001','CRIME','GC-101','gc-res-1','Theft','Bike stolen','High');

INSERT INTO Report (report_id, report_type, society_id, reported_by, is_anonymous, category, title, severity)
VALUES ('ISSUE-102','ISSUE','GC-101','gc-res-1',TRUE,'Drainage','Test','Low');
*/
-- select * from Report;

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
    values(report_id, old_status, new_status,
                            changed_by, note)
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



