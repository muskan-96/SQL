use swiggy;

-- 1.Syntax Errors 
select * form restaurants;

-- 2. Logical Errors 
select * from restaurants where rating > 4.0 and rating < 2.0;

-- 3.Data Type Exception 
select * from restaurants where rating ='high';

-- 4. Performance errors
select * from restaurants where rating = 4.5;

-- 5. Aggregate function errors
select city,count(*) from restaurants;
select city,count(*) from restaurants group by city;

-- 6.subquery exception 
select * from restaurants where id =( select id from restaurants where city ='NOnExistedCity');

-- 7. Constraint Errors
insert into restaurants(id,name,city,rating)
values(301,'invalid','Mumbai',6)

-- Function Errors
-- Indexing Errors
-- Transaction Errors
-- Permission and Access Errors
-- Temporary Table Errors
-- Data Import/Export Errors

