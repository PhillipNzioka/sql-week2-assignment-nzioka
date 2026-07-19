-- ================== SECTION A- Building the database (DDL) =========================
-- Name: Phillip Nzioka
-- Date: 2026-7-19
-- ====================================================================================

--------------------------------------
-- Creating Schema 'greenwood_academy'
--------------------------------------
CREATE SCHEMA IF NOT EXISTS greenwood_academy;

SET search_path TO greenwood_academy;

------------------------------
-- Creating the students table
------------------------------
CREATE TABLE students (
	student_id		INT PRIMARY KEY,
	first_name		VARCHAR(50) NOT NULL,
	last_name		VARCHAR(50) NOT NULL,
	gender			VARCHAR(1),
	date_of_birth	DATE,
	class			VARCHAR(10),
	city			VARCHAR(50)
);

------------------------------
-- Creating the subjects table
------------------------------
CREATE TABLE subjects (
	subject_id		INT	PRIMARY KEY,
	subject_name	VARCHAR(100) NOT NULL UNIQUE,
	department		VARCHAR(50),
	teacher_name	VARCHAR(100),
	credits			INT
);

----------------------------------
-- Creating the exam_results table
----------------------------------
CREATE TABLE exam_results (
	result_id	INT	PRIMARY KEY,
	student_id	INT	NOT NULL 
		REFERENCES greenwood_academy.students (student_id),
	subject_id	INT	NOT NULL 
		REFERENCES greenwood_academy.subjects (subject_id),
	marks		INT	NOT NULL,
	exam_date	DATE,
	grade		VARCHAR(2)
);

-----------------------------------------
-- Adding column phone_number to students
-----------------------------------------
ALTER TABLE greenwood_academy.students 
ADD COLUMN phone_number	VARCHAR(20);

---------------------------------------------------------
-- Renaming credits to credit_hours in the subjects table
---------------------------------------------------------
ALTER TABLE  greenwood_academy.subjects 
RENAME COLUMN credits TO credit_hours;

---------------------------------------------------------
-- Dropping the phone_number column in the students table
---------------------------------------------------------
ALTER TABLE students 
DROP COLUMN phone_number;


-----------------------------------------
-- Quick Sanity Check
-----------------------------------------
SELECT * FROM greenwood_academy.students;
SELECT * FROM greenwood_academy.subjects;
SELECT * FROM greenwood_academy.exam_results;