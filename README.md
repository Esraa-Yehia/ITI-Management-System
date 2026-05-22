# ITI Management System — Database Project

## About
This is my first database project built completely from scratch,
where I designed the system, created the ERD, mapped it to 
relational tables, and implemented it using SQL Server.

Every step was a learning experience — from drawing the first 
entity on paper to writing the final query.


---

## Project Overview

This project manages ITI's academic activities including:
- Students & their dependents
- Departments (tracks) & locations
- Instructors & contact info
- Courses & topics
- Enrollments & teaching assignments

---

##  Project Files

| File | Description |
|------|-------------|
| `DB Project.sql` | Full SQL script (DDL + DML + Queries) |
| `ERD.png` | Entity Relationship Diagram |
| `Mapping.png` | Relational Mapping diagram |
| `ERD_excalidraw.excalidraw` | Editable ERD file |
| `Mapping_excalidraw.excalidraw` | Editable Mapping file |
| `Requirements Document.pdf` | Requirements document (PDF) |

---

## Database Schema

| Table | Description |
|-------|-------------|
| `Student` | Student info |
| `Dependent` | Emergency contacts (Weak Entity) |
| `Department` | Academic tracks |
| `Dept_Location` | Department office locations |
| `Instructor` | Instructor info |
| `Instructor_Phone` | Instructor phone numbers |
| `Course` | Available courses |
| `Topic` | Course topics/categories |
| `Student_Course` | Student enrollments + grades |
| `Instructor_Course` | Teaching assignments + evaluations |

---

## 🛠️ Tools Used

- **SQL Server (SSMS)** — Database implementation
- **Excalidraw** — ERD & Mapping diagrams
- **Microsoft Word** — Requirements document

---

## 📌 Key Concepts Applied

- ER Modeling (Entities, Relationships, Attributes)
- Weak Entity (Dependent)
- Multivalued Attributes (Phone, Location)
- Derived Attribute (Total_Salary)
- Relational Mapping rules
- DDL (CREATE, ALTER)
- DML (INSERT, UPDATE)
- SQL Queries (SELECT, JOIN, GROUP BY, Subqueries)
