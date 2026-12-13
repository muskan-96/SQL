USE employees;
DROP TABLE IF EXISTS Employes;
CREATE TABLE if not EXISTS Employes(
    employee_id  SERIAL PRIMARY KEY,
    firstname VARCHAR(20),
    lastname VARCHAR(20),
    department_id INT,
    hiredate DATE
);
-- Inset values in single row 
INSERT INTO Employes(employee_id,firstname,lastname,department_id,hiredate)
VALUES (1,'Muskan','khan',1,'2021-08-16');
SELECT * from Employes;

-- insert multiple rows 
insert into Employes(employee_id,firstname,lastname,department_id,hiredate)
VALUES
(2,'Umair','Khan',2,'2021-08-17'),
(3,'Hasmath','unnissa',3,'2021-08-10'),
(4,'Mohammed','Moulana',4,'2021-08-18');
SELECT * FROM Employes;

-- Add partial data
INSERT into Employes(firstname,lastname)
VALUES('Abdul','salam');
SELECT * from Employes;

-- inserting data in different order 
INSERT INTO Employes(department_id,hiredate,lastname,firstname )
VALUES(6,'2022-08-20','Balkeez','Bi');
SELECT * from Employes;