import sqlite3
from pathlib import Path


DATABASE_PATH = Path(__file__).with_name("practice.db")
SQL_PATH = Path(__file__).with_name("practice.sql")


def show_results(connection: sqlite3.Connection, title: str, query: str) -> None:
    print(f"\n{title}")
    cursor = connection.execute(query)
    if cursor.description is not None:
        print(" | ".join(column[0] for column in cursor.description))
        for row in cursor.fetchall():
            print(" | ".join(str(value) for value in row))


def main() -> None:
    connection = sqlite3.connect(DATABASE_PATH)
    connection.execute("PRAGMA foreign_keys = ON")

    try:
        # Add City to an existing Students table created before this assignment.
        existing_table = connection.execute(
            "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'Students'"
        ).fetchone()
        if existing_table is not None:
            columns = {
                row[1] for row in connection.execute("PRAGMA table_info(Students)")
            }
            if "City" not in columns:
                connection.execute("ALTER TABLE Students ADD COLUMN City TEXT")
                connection.commit()

        connection.executescript(SQL_PATH.read_text(encoding="utf-8"))

        print("Database ready:", DATABASE_PATH)
        print("Student with ID 1 now has updated marks.")
        deleted_student = connection.execute(
            "SELECT 1 FROM Students WHERE Student_ID = 8"
        ).fetchone()
        print("Student with ID 8 deleted:", deleted_student is None)

        # 15. Run SQL queries using Python.
        queries = [
            ("3. All students", "SELECT * FROM Students ORDER BY Student_ID"),
            (
                "4. Students with marks greater than 80",
                "SELECT * FROM Students WHERE Marks > 80 ORDER BY Marks DESC",
            ),
            (
                "5. Students sorted by marks (descending)",
                "SELECT * FROM Students ORDER BY Marks DESC, Student_ID",
            ),
            (
                "6. Top 3 students",
                "SELECT * FROM Students ORDER BY Marks DESC, Student_ID LIMIT 3",
            ),
            (
                "7. Average marks",
                "SELECT ROUND(AVG(Marks), 2) AS Average_Marks FROM Students",
            ),
            ("8. Student count", "SELECT COUNT(*) AS Student_Count FROM Students"),
            (
                "9. Students grouped by city",
                "SELECT City, COUNT(*) AS Student_Count "
                "FROM Students GROUP BY City ORDER BY City",
            ),
            (
                "13. INNER JOIN: students with courses",
                "SELECT Students.Name, Courses.Course_Name "
                "FROM Students INNER JOIN Courses "
                "ON Students.Student_ID = Courses.Student_ID "
                "ORDER BY Students.Student_ID",
            ),
            (
                "14. LEFT JOIN: all students and any courses",
                "SELECT Students.Name, Courses.Course_Name "
                "FROM Students LEFT JOIN Courses "
                "ON Students.Student_ID = Courses.Student_ID "
                "ORDER BY Students.Student_ID",
            ),
        ]
        for title, query in queries:
            show_results(connection, title, query)
    finally:
        connection.close()


if __name__ == "__main__":
    main()
