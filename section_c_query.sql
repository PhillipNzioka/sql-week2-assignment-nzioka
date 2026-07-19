-- ============ SECTION C - Querying the Data (Filtering with WHERE) ============================
-- Name: Phillip Nzioka
-- Date: 2026-7-19
-- ==============================================================================================


SET search_path TO greenwood_academy;

--------------------------------------------------
-- a query to find all students who are in Form 4.
--------------------------------------------------
SELECT student_id, first_name, last_name
FROM greenwood_academy.students 
WHERE class = 'Form 4';

-----------------------------------------------------------
-- a query to find all subjects in the Sciences department.
-----------------------------------------------------------
SELECT subject_name, department
FROM greenwood_academy.subjects 
WHERE department = 'Sciences';

--------------------------------------------------------
-- a query to find all exam results where the marks are 
-- greater than or equal to 70.
--------------------------------------------------------
SELECT marks 
FROM greenwood_academy.exam_results 
WHERE marks >= 70;

-----------------------------------------------------------------
-- a query to find all female students only. (Hint: gender = 'F')
-----------------------------------------------------------------
SELECT first_name, last_name, gender
FROM greenwood_academy.students
WHERE gender = 'F';

-------------------------------------------------------------------
-- a query to find all students who are in Form 3 AND from Nairobi.
-------------------------------------------------------------------
SELECT first_name, last_name, class, city
FROM greenwood_academy.students
WHERE class = 'Form 3'
    AND city = 'Nairobi';

------------------------------------------------------------
-- a query to find all students who are in Form 2 OR Form 4.
------------------------------------------------------------
SELECT first_name, last_name, class
FROM greenwood_academy.students 
WHERE class IN ('Form 3', 'Form 4')
ORDER BY class;

-----------------------------------------
-- Quick Sanity Check
-----------------------------------------
SELECT * FROM greenwood_academy.students;
SELECT * FROM greenwood_academy.subjects;
SELECT * FROM greenwood_academy.exam_results;