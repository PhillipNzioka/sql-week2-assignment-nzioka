-- ====================== SECTION E - COUNT ==================================================
-- Name: Phillip Nzioka
-- Date: 2026-7-19
-- ===========================================================================================

SET search_path TO greenwood_academy;

---------------------------------------------
-- How many students are currently in Form 3?
---------------------------------------------
SELECT COUNT(*) AS num_of_form_3_students
FROM greenwood_academy.students 
WHERE class = 'Form 3';

----------------------------------------------------
-- How many exam results have a mark of 70 or above?
----------------------------------------------------
SELECT COUNT(*) AS marks_above_or_equal_to_70
FROM greenwood_academy.exam_results 
WHERE marks >= 70;

-----------------------------------------
-- Quick Sanity Check
-----------------------------------------
SELECT * FROM greenwood_academy.students;
SELECT * FROM greenwood_academy.subjects;
SELECT * FROM greenwood_academy.exam_results;