-- INNER JOIN: Show assignments with their course names

SELECT courses.course_name, assignments.title
FROM courses
         INNER JOIN assignments
                    ON courses.course_id = assignments.course_id;


-- WHERE: Find assignments belonging to course 1

SELECT title, due_date, completed
FROM assignments
WHERE course_id = 1;


-- GROUP BY: Count assignments for each course

SELECT course_id, COUNT(*) AS assignment_count
FROM assignments
GROUP BY course_id;


-- JOIN + WHERE + GROUP BY:
-- Count incomplete assignments for each course

SELECT courses.course_name,
       COUNT(assignments.assignment_id) AS assignment_count
FROM courses
         INNER JOIN assignments
                    ON courses.course_id = assignments.course_id
WHERE assignments.completed = FALSE
GROUP BY courses.course_id, courses.course_name;



-- UPDATE: Mark an assignment as completed
-- Example only: replace 999 with an existing assignment ID
-- Running this query modifies the matching record

UPDATE assignments
SET completed = TRUE
WHERE assignment_id = 999;



-- Count assignments for each course
-- Demonstrates LEFT JOIN, GROUP BY, and COUNT

SELECT
    courses.course_name,
    COUNT(assignments.assignment_id) AS total_assignments
FROM courses
         LEFT JOIN assignments
                   ON courses.course_id = assignments.course_id
GROUP BY courses.course_id, courses.course_name
ORDER BY courses.course_name;


-- View all assignments, newest ID first
SELECT *
FROM assignments
ORDER BY assignment_id DESC;

-- INSERT: Add a new assignment to course 1
-- Example only: running this creates a new record

INSERT INTO assignments
(course_id, title, due_date, completed)
VALUES
    (1, 'Practice SQL INSERT', '2026-12-18', FALSE);

-- DELETE: Remove an assignment by its ID
-- Example only: do not execute unless you intend to delete the record

DELETE FROM assignments
WHERE assignment_id = 999;

-- INSERT: Add a new course
INSERT INTO courses (course_name)
VALUES ('Practice Course');


-- SELECT: Load available courses
SELECT course_name
FROM courses
ORDER BY course_name;


-- WHERE: Find the selected course ID
SELECT course_id
FROM courses
WHERE course_name = 'CS330 Databases';


-- JOIN + WHERE + AND + ORDER BY:
-- Filter by course and completion status

SELECT assignments.assignment_id,
       courses.course_name,
       assignments.title,
       assignments.due_date,
       assignments.completed
FROM assignments
         INNER JOIN courses
                    ON assignments.course_id = courses.course_id
WHERE courses.course_name = 'CS330 Databases'
  AND assignments.completed = FALSE
ORDER BY assignments.due_date ASC;

-- =========================================
-- WEEK 8: DASHBOARD STATISTICS
-- =========================================

-- Total assignments
SELECT COUNT(*) AS total
FROM assignments;


-- Completed assignments
SELECT COUNT(*) AS total
FROM assignments
WHERE completed = TRUE;


-- Pending assignments
SELECT COUNT(*) AS total
FROM assignments
WHERE completed = FALSE;


-- Total courses
SELECT COUNT(*) AS total
FROM courses;


-- =========================================
-- WEEK 9: EDIT, FILTER AND SORT
-- =========================================

-- UPDATE: Edit an assignment
-- Example only: modifies the matching record

UPDATE assignments
SET title = 'Updated Assignment',
    due_date = '2026-12-20'
WHERE assignment_id = 999;


-- WHERE: View pending assignments
SELECT *
FROM assignments
WHERE completed = FALSE;


-- WHERE: View completed assignments
SELECT *
FROM assignments
WHERE completed = TRUE;


-- ORDER BY: Earliest due date first
SELECT *
FROM assignments
ORDER BY due_date ASC;


-- ORDER BY: Latest due date first
SELECT *
FROM assignments
ORDER BY due_date DESC;
