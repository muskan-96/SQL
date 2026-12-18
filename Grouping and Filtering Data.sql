use gfg;
select * from  products;
-- This query counts the number of products for each brand.
select brand_tag, count(product_tag) as totalproduct from products
group by brand_tag
order by totalproduct DESC;
