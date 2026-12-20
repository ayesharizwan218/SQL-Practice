-- Final Practical: Class Assignment
-- Run main.py to initialize the database and display the results.

-- 1. Create a Students table.
CREATE TABLE IF NOT EXISTS Students (
    Student_ID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Age INTEGER NOT NULL,
    Marks REAL NOT NULL,
    City TEXT
);

-- 12. Create a Courses table.
CREATE TABLE IF NOT EXISTS Courses (
    Course_ID INTEGER PRIMARY KEY,
    Course_Name TEXT NOT NULL,
    Student_ID INTEGER NOT NULL REFERENCES Students(Student_ID)
);

-- 2. Insert at least 7 student records.
INSERT OR IGNORE INTO Students (Student_ID, Name, Age, Marks, City) VALUES
    (1, 'Ayesha', 21, 67, 'Dhaka'),
    (2, 'Rahim', 20, 85, 'Barisal'),
    (3, 'Karim', 22, 78, 'Dhaka'),
    (4, 'Nila', 19, 92, 'Chattogram'),
    (5, 'Rafi', 21, 73, 'Dhaka'),
    (6, 'Tania', 20, 88, 'Sylhet'),
    (7, 'Imran', 23, 81, 'Khulna'),
    (8, 'Mona', 18, 69, 'Dhaka');

UPDATE Students SET City = 'Dhaka' WHERE Student_ID = 1 AND City IS NULL;

-- 10. Update one student's marks.
UPDATE Students SET Marks = 88 WHERE Student_ID = 1;

-- 11. Delete one student's record.
DELETE FROM Students WHERE Student_ID = 8;

-- Add courses for some students so the LEFT JOIN also shows students
-- who are not enrolled in a course.
INSERT OR IGNORE INTO Courses (Course_ID, Course_Name, Student_ID) VALUES
    (1, 'Mathematics', 1),
    (2, 'Science', 2),
    (3, 'English', 3),
    (4, 'Computer Studies', 4),
    (5, 'History', 5);

-- 3. Display all records.
SELECT * FROM Students ORDER BY Student_ID;

-- 4. Find students with marks greater than 80.
SELECT * FROM Students WHERE Marks > 80 ORDER BY Marks DESC;

-- 5. Sort students by marks (descending).
SELECT * FROM Students ORDER BY Marks DESC, Student_ID;

-- 6. Display the top 3 students.
SELECT * FROM Students ORDER BY Marks DESC, Student_ID LIMIT 3;

-- 7. Calculate the average marks.
SELECT ROUND(AVG(Marks), 2) AS Average_Marks FROM Students;

-- 8. Count the students.
SELECT COUNT(*) AS Student_Count FROM Students;

-- 9. Group students by city.
SELECT City, COUNT(*) AS Student_Count
FROM Students
GROUP BY City
ORDER BY City;

-- 13. Perform an INNER JOIN.
SELECT Students.Name, Courses.Course_Name
FROM Students
INNER JOIN Courses ON Students.Student_ID = Courses.Student_ID
ORDER BY Students.Student_ID;

-- 14. Perform a LEFT JOIN.
SELECT Students.Name, Courses.Course_Name
FROM Students
LEFT JOIN Courses ON Students.Student_ID = Courses.Student_ID
ORDER BY Students.Student_ID;
