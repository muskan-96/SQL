select *,rank() over() from swiggy.restaurants;
select * ,rank() over(partition by city) from swiggy.restaurants;
-- Row number every restaurant fro most expensive to least expensive as per their city 
select * ,rank() over(order by cost desc)as 'rank',
dense_rank() over (order by cost desc) as 'dense_rank',
row_number() over (order by cost desc) as 'Row_rank'
from swiggy.restaurants;

-- 6. Rank every restaurant from most expensive to least expensive as per their city along with its city(Adilabad)
select*,row_number() over(partition by city order by cost desc) as 'rank' from swiggy.restaurants;
select *,concat(city,'-',row_number() over(partition by city order by cost desc ) )as 'rank' from swiggy.restaurants;
select*,row_number() over(partition by rating_count order by cost desc) as 'rank' from swiggy.restaurants;
-- 7.Find top 5  restaurants of every city as per their revenue 
select *from (select *, 
cost * rating_count as 'revenue',
row_number() over(partition by city order by  cost * rating_count desc )as 'rank' from  swiggy.restaurants)
t where t.rank < 6 ;
-- 7.Find top 5  restaurants of every cuisine as per their revenue 
select *from (select *, 
cost * rating_count as 'revenue',
row_number() over(partition by cuisine order by  cost * rating_count desc )as 'rank' from  swiggy.restaurants)
t where t.rank < 6 ;
