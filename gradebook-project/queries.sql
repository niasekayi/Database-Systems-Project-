-- TASK 4: Average, Highest, Lowest score
SELECT AVG(score), MAX(score), MIN(score)
FROM Score
WHERE assignment_id = 1;

-- TASK 5: List all students in a course
SELECT s.*
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
WHERE e.course_id = 1;

-- TASK 6: List students and all their scores
SELECT s.first_name, s.last_name, a.name, sc.score
FROM Student s
JOIN Score sc ON s.student_id = sc.student_id
JOIN Assignment a ON sc.assignment_id = a.assignment_id
WHERE a.course_id = 1;

-- TASK 7: Add an assignment
INSERT INTO Assignment VALUES (4, 1, 1, 'HW3', 100);

-- TASK 8: Change category percentages
UPDATE Category
SET weight = 25
WHERE category_id = 1;

-- TASK 9: Add 2 points to all students
UPDATE Score
SET score = score + 2
WHERE assignment_id = 1;

-- TASK 10: Add 2 points to students with 'Q'
UPDATE Score
SET score = score + 2
WHERE student_id IN (
    SELECT student_id
    FROM Student
    WHERE last_name LIKE '%Q%'
);

-- TASK 11: Compute final grade
SELECT s.student_id,
       SUM((sc.score / a.max_score) * c.weight) AS final_grade
FROM Score sc
JOIN Assignment a ON sc.assignment_id = a.assignment_id
JOIN Category c ON a.category_id = c.category_id
JOIN Student s ON sc.student_id = s.student_id
WHERE a.course_id = 1
GROUP BY s.student_id;

-- TASK 12: Compute grade dropping lowest
SELECT s.student_id,
       SUM((sc.score / a.max_score) * c.weight) AS final_grade
FROM Score sc
JOIN Assignment a ON sc.assignment_id = a.assignment_id
JOIN Category c ON a.category_id = c.category_id
JOIN Student s ON sc.student_id = s.student_id
WHERE sc.score NOT IN (
    SELECT MIN(sc2.score)
    FROM Score sc2
    JOIN Assignment a2 ON sc2.assignment_id = a2.assignment_id
    WHERE a2.category_id = a.category_id
    GROUP BY sc2.student_id, a2.category_id
)
GROUP BY s.student_id;

-- SHOW TABLE CONTENTS
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Category;
SELECT * FROM Assignment;
SELECT * FROM Score;