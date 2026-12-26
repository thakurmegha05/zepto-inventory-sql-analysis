Create database if not exists zepto;
use zepto;
create table zepto(
     sku_id INT AUTO_INCREMENT primary key,
     category varchar(120),
     name varchar(150) not null,
     mrp numeric(8,2),
     discountPercent numeric(5,2),
     availableQuantity integer,
     discountedSellingPrice numeric(8,2),
     weightInGrs integer,
     outOfStock boolean,
     quantity integer
);
-- data exploration --
select count(*) from zepto;
-- data format --
select * from zepto;
-- sample data --
select * from zepto limit 10;

-- check for any null values --
select * from zepto
where 
     category is null 
     or
     name is null
     or
     mrp is null
     or
     discountPercent is null
     or
     availableQuantity is null
     or
     discountedSellingPrice is null
     or
	 weightInGrs is null
     or
     outOfStock is null
     or
     quantity is null;
     
-- check different product categories available --
SELECT DISTINCT
    category
FROM
    zepto
ORDER BY category;

-- check if products are not out of stock --
select * 
from zepto
where outOfStock = 0; 

-- count of total numbers of products in stock and out of stock --
select outOfStock, count(sku_id)
from zepto
group by outOfStock;

-- product names present multiple times --
select name, count(sku_id) as "number of sku"
from zepto
group by name
having count(sku_id) > 1
order by count(sku_id) desc;
-- the above results came due to different packaging, different weights, which is common in e-commerce dataset. --

-- data cleaning --

-- price of any product as zero --
select * 
from zepto
where mrp = 0
or
discountedSellingPrice = 0;

-- converting paise to rupees --
update zepto
set 
mrp = mrp/100.00,
discountedSellingPrice = discountedSellingPrice/100.00;

set sql_safe_updates = 0;

-- business insights --
-- Q1. top 10 best-value products based on the discount percentage --
select distinct name, mrp, discountPercent, discountedSellingPrice
from zepto
order by discountPercent desc
limit 10;

-- Q2. products with high mrp but out of stock --
select distinct name, mrp, discountPercent, discountedSellingPrice, outOfStock
from zepto
where outOfStock = 1
order by mrp desc;

-- Q3. estimated revenue for each category --
select category,
sum(availableQuantity*discountedSellingPrice) as revenue
from zepto
group by category
order by revenue desc;

-- Q4. products having mrp > 500 and discount < 10% --
select *
from zepto 
where mrp > 500 and discountPercent < 10.00
order by mrp desc, discountPercent desc ; 

-- Q5. top 5 categories offering the highest average discount percentage --
select category, avg(discountPercent) as "average"
from zepto
group by category
order by average desc
limit 5;

-- Q6. find the price per gram for the products above 100gm and sort by the best value. --
select name, category, discountedSellingPrice, weightInGrs, discountedSellingPrice/weightInGrs as "price per gram"
from zepto
where weightInGrs > 100
order by "price per gram" desc;

-- Q7. group the products into categories like low , medium, bulk based on their weights in gms. --
select distinct name, category, weightInGrs,
case
    when weightInGrs >= 5000 then "bulk"
    when weightInGrs between 2000 and 4999 then "medium"
    when weightInGrs < 2000 then "low"
end as product_weight_category
from zepto;

select max(weightInGrs), min(weightInGrs)
from zepto;

-- Q8. what is the total inventory weight per category?
select category, 
sum(weightInGrs * availableQuantity) as total_weight
from zepto
group by category
order by total_weight desc;
































 








