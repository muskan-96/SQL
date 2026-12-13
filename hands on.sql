-- create database gfg;
use gfg;

-- showing the Dataset
select * from  products;
-- showing specific columns
select product_name,brand_name from products;
 -- showing specific column in specific order
 select brand_name,product_name from products;
 -- create a new column with mathematical functions | Making Discount Amount
 select brand_name,product_name,marked_price,discounted_price,marked_price - discounted_price as discounted_amount from products;
  
 -- create a new column with mathematical functions | Making Rating count 
  select brand_name,product_name,rating,rating_count,rating * rating_count as rating_filter from products;
  
   -- create a new column with mathematical functions | Making Discount Percentage
   select brand_name,product_name,marked_price,discounted_price,((marked_price - discounted_price)/marked_price)*100 as discounted_percentage from products;
   
   -- finding Unique values
   select distinct(brand_name) as unique_brands from products;
    
    -- Adding where Clause 
    select product_name,brand_name from products where brand_tag= 'Adidas';
    -- Adding distinct with where | unique products served by Addidas
    select distinct(product_tag), brand_name from products where brand_tag='Adidas';
        -- Adding distinct with where | unique products served by Addidas
	select count(distinct(product_tag)) from products where brand_tag='Adidas';
    
    -- products with multiple where clause uwith And
     select brand_name,product_name,marked_price,discounted_price from products where brand_tag ='Adidas' and discounted_price>5000;
	select brand_name,product_name,marked_price,discounted_price from products where discounted_price>5000 and discounted_price<8000;
-- products with Between
	select brand_name,product_name,marked_price,discounted_price from products where discounted_price between 5000 and 8000;
-- Adding more filters
select brand_name,product_name,marked_price,discounted_price from products 
where (discounted_price between 2000 and 8000) and brand_tag ='Adidas' and rating>1 and rating_count>10;
-- using or 
select product_name,product_tag,brand_tag,discounted_price from products
where (brand_tag='Adidas' or brand_tag='Puma') and discounted_price between 3000 and 5000;
-- using not 
select product_name,product_tag,brand_tag,discounted_price from products
where not (brand_tag='Adidas' or brand_tag='Puma') and discounted_price between 3000 and 5000;

-- using in 
select product_name,product_tag,brand_tag,discounted_price from products
where brand_tag in ('Adidas','Puma') and discounted_price between 3000 and 5000;

-- using not in 
select product_name,product_tag,brand_tag,discounted_price from products
where brand_tag not in ('Adidas','Puma') and discounted_price between 3000 and 5000;

--






	
    
   
 
