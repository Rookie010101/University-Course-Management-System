# 🎓 University Course Management System
### A Comprehensive SQL Database Project

![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-28a745?style=for-the-badge)
![Queries](https://img.shields.io/badge/Queries-16+-orange?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-5-blueviolet?style=for-the-badge)

---

## 📌 Project Overview

A fully functional **relational database system** built with MySQL to manage university operations — covering students, courses, instructors, enrollments, and departments.

This project demonstrates real-world SQL proficiency through **16+ queries** spanning CRUD operations, complex JOINs, subqueries, aggregations, window functions, and CASE expressions.

> 🏫 Built as part of the **Red & White Skill Education** Final Project

---

## 🗂️ Database Schema

The system consists of **5 normalized tables**:

| Table | Description |
|---|---|
| `students` | Personal & enrollment details of students |
| `courses` | Course catalog with credits and department |
| `instructors` | Faculty info with department & salary |
| `enrollments` | Many-to-many: students ↔ courses |
| `departments` | Academic departments within the university |

### 🔗 Entity-Relationship Diagram

![ER Diagram](screenshots/ER_Diagram.png)

---

## ⚙️ Features & Queries Implemented

### 🔧 1. CRUD Operations
Full **Create, Read, Update, Delete** operations implemented across all 5 tables with realistic sample data (20 students, 8 courses, 3 instructors).

### 📊 2. Analytical Queries

| # | Query | Technique Used |
|---|---|---|
| 1 | Students enrolled after 2022 | `WHERE` + `YEAR()` |
| 2 | Courses by Mathematics dept. | `JOIN` + `WHERE` filter |
| 3 | Courses with >2 enrolled students | `HAVING` + Subquery |
| 4 | Students in BOTH SQL & Data Structures | `GROUP BY` + `HAVING COUNT` |
| 5 | Students in NEITHER of those courses | `NOT IN` + Subquery |
| 6 | Avg. credits across all courses | `AVG()` aggregate |
| 7 | Highest-paid instructor in CS dept. | `ORDER BY` + `LIMIT` |
| 8 | Student count per department | `RIGHT JOIN` + `GROUP BY` |
| 9 | Students with their courses | Nested `JOIN` |
| 10 | All students (incl. unenrolled) | `LEFT JOIN` |
| 11 | Courses with >10 enrollments | `HAVING` filter |
| 12 | Enrollment year extraction | `YEAR()` + `GROUP BY` |
| 13 | Instructor full names | `CONCAT()` |
| 14 | Running total of enrollments | `SUM() OVER()` Window Function |
| 15 | Student seniority labels | `CASE` + `TIMESTAMPDIFF()` |

---

## 📸 Query Output Snapshots

<table>
  <tr>
    <td align="center"><b>📋 Courses with 2+ Students</b><br><img src="screenshots/course_with_morethan2_stu.png" width="300"/></td>
    <td align="center"><b>📅 Enrollment Year Extract</b><br><img src="screenshots/enrollment_year.png" width="300"/></td>
  </tr>
  <tr>
    <td align="center"><b>💰 Max Salary — CS Dept.</b><br><img src="screenshots/max_salary.png" width="300"/></td>
    <td align="center"><b>🏃 Running Total</b><br><img src="screenshots/running_total.png" width="300"/></td>
  </tr>
  <tr>
    <td align="center"><b>🎓 Student Level (CASE)</b><br><img src="screenshots/student_level.png" width="300"/></td>
    <td align="top"><b>🏛️ Students per Department</b><br><img src="screenshots/stu_each_dept.png" width="300"/></td>
  </tr>
</table>

---

## 🧠 Key SQL Concepts Demonstrated

```sql
-- Window Function: Running Total
SELECT c.CourseName,
       COUNT(e.StudentID),
       SUM(COUNT(e.StudentID)) OVER(ORDER BY c.CourseName) AS Running_Total
FROM courses c
JOIN enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseName;
```

```sql
-- CASE Expression: Student Seniority
SELECT FirstName, LastName,
  CASE
    WHEN TIMESTAMPDIFF(MONTH, EnrollmentDate, CURDATE()) > 48 THEN 'Senior'
    ELSE 'Junior'
  END AS Student_Level
FROM students;
```

```sql
-- Subquery + HAVING: Enrolled in Both Courses
SELECT s.Firstname
FROM students s
JOIN enrollments e ON s.StudentID = e.StudentID
JOIN courses c ON e.CourseID = c.CourseID
WHERE c.coursename IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.FirstName
HAVING COUNT(DISTINCT c.courseid) = 2;
```

---

## 🚀 Getting Started

```bash
# 1. Clone this repository
git clone https://github.com/your-username/university-course-management.git

# 2. Open MySQL Workbench or any MySQL client

# 3. Run the SQL script
source Uni_course_mgmt_sys.sql
```

**Requirements:** MySQL 8.0+

---

## 📁 File Structure

```
📦 university-course-management/
├── 📄 Uni_course_mgmt_sys.sql     
├── 🖼️ ER_Diagram.png              # Entity-Relationship Diagram
├── 🖼️ course_with_morethan2_stu.png
├── 🖼️ enrollment_year.png
├── 🖼️ max_salary.png
├── 🖼️ running_total.png
├── 🖼️ student_level.png
├── 🖼️ stu_each_dept.png
├── 🖼️ stu_count_morethan10.png
├── 🖼️ stu_neither_in_both_courses.png
├── 🖼️ no_with_two_courses.png
└── 📄 README.md
```

---

## 💡 What I Learned

- Designing normalized relational schemas with proper **primary & foreign keys**
- Writing complex **multi-table JOINs** (INNER, LEFT, RIGHT)
- Using **subqueries** for filtering with `NOT IN` and derived tables
- Applying **window functions** (`SUM() OVER`) for analytics
- Working with **date functions** (`YEAR()`, `TIMESTAMPDIFF()`, `CURDATE()`)
- Combining **CASE expressions** for conditional logic in SELECT

---

## 👤 Author

**CHIRAG MODI**
🔗 [LinkedIn](https://linkedin.com/in/chirag-modi) • 🐙 [GitHub](https://github.com/Rookie010101)

---

<p align="center">
  <i>Built with ❤️ and a lot of SQL at Red & White Skill Education</i>
</p>