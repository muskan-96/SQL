-- creating first table 
DROP TABLE IF EXISTS students;
CREATE TABLE if not EXISTS students (id INT ,name VARCHAR(100),age INT ,department VARCHAR(100));
SELECT * from students;
-- TABLE with constraints

CREATE TABLE  student
( id INT  SERIAL DEFAULT VALUE,
name VARCHAR(100) not NULL,
age INT CHECK(age>18),
department VARCHAR(20),
registered DATE);
SELECT * from student;
-- Adding new column
ALTER TABLE student  add COLUMN mail VARCHAR(30);
SELECT * from student;
-- Renaming the column
 ALTER TABLE student RENAME COLUMN id to student_id;
SELECT * from student ;
-- dropping the column
ALTER TABLE student DROP COLUMN mail;
SELECT * from student;

