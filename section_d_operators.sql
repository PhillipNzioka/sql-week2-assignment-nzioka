-- ================= SECTION D - Range, Membership & Search Operators ================================
-- Name: Phillip Nzioka
-- Date: 2026-7-19
-- ===================================================================================================

SET search_path TO greenwood_academy;

-----------------------------------------------------------------------
-- find all exam results where marks are between 50 and 80 (inclusive).
-----------------------------------------------------------------------
SELECT marks
FROM greenwood_academy.exam_results 
WHERE marks BETWEEN 50 AND 60;

------------------------------------------------------------------------------
-- find all exams that took place between 15th March 2024 and 18th March 2024.
------------------------------------------------------------------------------
SELECT *
FROM greenwood_academy.exam_results
WHERE exam_date BETWEEN '2024-03-15' AND '2024-03-18';

----------------------------------------------------------------------
-- find all students who live in Nairobi, Mombasa, or Kisumu - use IN.
----------------------------------------------------------------------
SELECT first_name, last_name, city
FROM greenwood_academy.students
WHERE city IN ('Nairobi', 'Mombasa', 'Kisumu');

-----------------------------------------------------------------------------
-- a query to find all students who are NOT in Form 2 or Form 3 - use NOT IN.
-----------------------------------------------------------------------------
SELEcT first_name, last_name, class
FROM greenwood_academy.students
WHERE class NOT IN ('Form 2', 'Form 3');

-----------------------------------------------------------------------------------
-- find all students whose first name starts with the letter 'A' or 'E' - use LIKE.
-----------------------------------------------------------------------------------
SELECT first_name
FROM greenwood_academy.students 
WHERE first_name LIKE 'A%'
	OR first_name LIKE 'E%';

--------------------------------------------------------------------
-- find all subjects whose subject name contains the word 'Studies'.
--------------------------------------------------------------------
SELECT subject_name
FROM greenwood_academy.subjects 
WHERE subject_name LIKE '%Studies%';

-----------------------------------------
-- Quick Sanity Check
-----------------------------------------
SELECT * FROM greenwood_academy.students;
SELECT * FROM greenwood_academy.subjects;
SELECT * FROM greenwood_academy.exam_results;