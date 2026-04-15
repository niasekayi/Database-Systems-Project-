
-- STUDENT TABLE
CREATE TABLE Student (
    student_id INTEGER PRIMARY KEY,
    first_name TEXT,
    last_name TEXT
);

-- COURSE TABLE
CREATE TABLE Course (
    course_id INTEGER PRIMARY KEY,
    department TEXT,
    course_number TEXT,
    course_name TEXT,
    semester TEXT,
    year INTEGER
);

-- ENROLLMENT TABLE
CREATE TABLE Enrollment (
    student_id INTEGER,
    course_id INTEGER,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- CATEGORY TABLE
CREATE TABLE Category (
    category_id INTEGER PRIMARY KEY,
    course_id INTEGER,
    name TEXT,
    weight REAL,
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- ASSIGNMENT TABLE
CREATE TABLE Assignment (
    assignment_id INTEGER PRIMARY KEY,
    course_id INTEGER,
    category_id INTEGER,
    name TEXT,
    max_score REAL,
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- SCORE TABLE
CREATE TABLE Score (
    student_id INTEGER,
    assignment_id INTEGER,
    score REAL,
    PRIMARY KEY (student_id, assignment_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (assignment_id) REFERENCES Assignment(assignment_id)
);


-- STUDENTS
INSERT INTO Student VALUES (1, 'Nia', 'Greene');
INSERT INTO Student VALUES (2, 'John', 'Quincy');
INSERT INTO Student VALUES (3, 'Alice', 'Brown');

-- COURSE
INSERT INTO Course VALUES (1, 'CS', '101', 'Intro to Programming', 'Spring', 2026);

-- ENROLLMENT
INSERT INTO Enrollment VALUES (1, 1);
INSERT INTO Enrollment VALUES (2, 1);
INSERT INTO Enrollment VALUES (3, 1);

-- CATEGORIES (must total 100)
INSERT INTO Category VALUES (1, 1, 'Homework', 20);
INSERT INTO Category VALUES (2, 1, 'Tests', 50);
INSERT INTO Category VALUES (3, 1, 'Participation', 10);
INSERT INTO Category VALUES (4, 1, 'Projects', 20);

-- ASSIGNMENTS
INSERT INTO Assignment VALUES (1, 1, 1, 'HW1', 100);
INSERT INTO Assignment VALUES (2, 1, 1, 'HW2', 100);
INSERT INTO Assignment VALUES (3, 1, 2, 'Test1', 100);

-- SCORES
INSERT INTO Score VALUES (1, 1, 90);
INSERT INTO Score VALUES (1, 2, 85);
INSERT INTO Score VALUES (1, 3, 88);

INSERT INTO Score VALUES (2, 1, 70);
INSERT INTO Score VALUES (2, 2, 75);
INSERT INTO Score VALUES (2, 3, 80);

INSERT INTO Score VALUES (3, 1, 95);
INSERT INTO Score VALUES (3, 2, 100);
INSERT INTO Score VALUES (3, 3, 92);


