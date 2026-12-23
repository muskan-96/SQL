use swiggy;
select * from restaurants;
-- create the view
drop view if exists rest;
create view rest as (select name,city,rating_count as 'orders' ,cuisine,cost,cost*rating_count as 'revenue' from restaurants);
select * from rest;

-- 2.Create the view
drop view if exists user_view;
create view  user_view as 
(select name ,city,rating,rating_count as 'orders',
cuisine,cost from restaurants);
select * from user_view;

-- 3. Create a view of sweet dishes 
create view  rest_of_sweet as (
select * from restaurants where cuisine in ('Sweets','Dessert','Bakery','Ice Cream'));
select * from  rest_of_sweet;

-- 4. Create a view of top 100 restaurants
 create view top_100 as (
 select * from restaurants order by  rating_count desc limit 100);
 select * from top_100;
 
 
-- 5. Create a view of least 100 restaurants
 create view least_100 as (
 select * from restaurants order by  rating_count asc limit 100);
 select * from least_100;
 
 -- 6.Create a view of top 1000 most expensive restaurants
 drop view if exists most_expensive;
 create view most_expensive as ( 
 select * from restaurants  order by  cost desc limit 1000);
 select * from most_expensive;
  
  -- 7. Create a view of top-rated restaurants in each city 
  drop view if exists top_rated_rest_per_city;
  create view  top_rated_rest_per_city as
  (
  select * from 
  (
  select *, row_number() over( partition by city order by rating_count* rating desc )as 'top_rated' from restaurants)
  as rank_table
  where rank_table.top_rated = 1);
  select * from top_rated_rest_per_city

  
