use employees;
SELECT * from Employees;
-- Basic case for sales team
SELECT name ,
case department
     when 'sales' then 'sales team'
     WHEN 'marketing' then 'marketing  team'
     ELSE 'other'
end as employees_name from Employees;
--
SELECT name ,
case 
     when age<30  then 'Young'
     WHEN age<=30 and age<=40 then 'mid-aged'
     ELSE 'senior'
end as employees_name from Employees;
-- Nested cases
SELECT name,age,department,
CASE
    when age<30 then 
      CASE
         WHEN department ='Sales' then 'Jr Sales'
         else 'junior'
      END
     when age>=30 and age<=40  then 'middle'
     ELSE 'senior'

end as employees_name from Employees;
-- Dealing with Null Department 
SELECT name,
CASE
   when department is  NULL then 'No Department Assigned'
   else department
end as department_status from Employees;
        
