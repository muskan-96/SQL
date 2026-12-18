-- basic query : find the average rating of products
select avg(rating)as 'average_rating' from gfg.products;
-- subquery in where clause: find the brand names with a rating higher than the average rating 
select brand_name from gfg.products where rating >(select avg(rating)as 'average_rating' from gfg.products);

-- subquery in select clause: Retrieve the product name along with the average rating of products
select product_name,rating,
(select avg(rating) from gfg.products) as 'avg_rating'
from gfg.products;
-- subquery with Multiple results : find the toatl rating count of products for each brand compared to the overall average rating count
select brand_name,
	(select sum(rating_count) from gfg.products where brand_name = p.brand_name) as total_rating_count
from (select distinct brand_name from gfg.products limit 5) as p;

-- same above subquery with groupby 
select brand_name,sum(rating_count)
from gfg.products
group by brand_name 
limit  5 ;
