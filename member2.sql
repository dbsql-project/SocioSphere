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
)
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
 REFERENCES Report(report_id)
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
if old.status="Closed" or old.status="Rejected" THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT ="The Issue/Crime is already closed !";
END IF;
SET new.updated_at=NOW();
if new.status="Resolved" or new.status="Closed" THEN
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

DELIMITER ;


