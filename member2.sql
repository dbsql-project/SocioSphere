CREATE DATABASE IF NOT EXISTS SocioSphere ;

CREATE TABLE IF NOT EXISTS Report(
report_id int primary key,
report_type varchar(10) NOT NULL CHECK(report_type="issue" or report_type="crime"),
society_if INT NOT NULL ,
reported_by INT,
is_anonymous BOOLEAN NOT NULL default false,
assigned_to int DEFAULT NULL,
category VARCHAR(50) NOT NULL,
title VARCHAR(150) NOT NULL,
description TEXT ,
location VARCHAR(150),
image_URL VARCHAR(255),
severity VARCHAR(10) NOT NULL ,CHECK(severity="Low" or severity="Medium" or severity="High" or severity="Critical"),
status VARCHAR(25) NOT NULL CHECK(status ="Open" or status ="Pending" or status ="Dispatch" or status ="In Progress" or status ="Under Investigation" or status ="Resolved" or status ="Rejected" or status ="Closed") DEFAULT("Open"),
upvotes INT NOT NULL ,DEFAULT 0 ,CHECK (upvotes>=0),
incident_time DATETIME ,
police_ref_no VARCHAR(40) UNIQUE ,
created_at DATETIME NOT NULL ,DEFAULT (NOW()),
updated_at DATETIME NOT NULL,
resolved_at DATETIME DEFAULT NULL
);
