use swiggy;
select * from restaurants ;

-- Creae a new table name 'sirsa_restaurants ' containing restaurant of sirsa only 
create table if not exists sirsa_restaurant as select * from restaurants where city='sirsa';
select * from sirsa_restaurant;

-- create a new table named 'city_statistics' containing aggregated statistic for each city 
create table if not exists city_statistics  as
   select city,avg(rating) as avg_rating ,count(*) as num_of_restaurants from restaurants group by city;
   select * from city_statistics;
   
   
-- Create a new table named 'expensive_restaurant' containing  restaurants with a cost greater than 500
create table if not exists expensive_restaurants as 
   select * from restaurants where cost >500 ;

  select * from  expensive_restaurants;