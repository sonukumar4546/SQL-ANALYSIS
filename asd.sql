use ecommerce_db;
select * from categories;
# How many products exist per category

select * from products;

select * from categories;
select c.category_name, count(*) from categories as c inner join products as p on c.category_id = p.category_id group by c.category_name;
 # 6. Which category has the highest average product price?
 select sum(price) from products;

select c.category_name, sum(p.price) from categories as c inner join products as p on c.category_id = p.category_id group by c.category_name;

SELECT c.category_id, c.category_name, COUNT(p.product_id) AS num_products
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY num_products;

# 9. Which 10 products have the lowest stock quantity?

select * from products;
select *,row_number() over(partition by category_id order by stock_quantity desc) 
   from products;
select *,row_number() over(order by stock_quantity asc) 
   from products limit 10;
   
select * from products order by stock_quantity asc limit 10;




-- What is the average number of items per order?
-- 15. Which month had the highest number of orders?
select count(*) from orders;
select count(*) from order_items;

select sum(quantity) from order_items;
with cow as(
select o.order_id,sum(quantity) as k from orders as o INNER JOIN ORDER_ITEMS AS oi on o.order_id = oi.order_id group by o.order_id)

select sum(k)  from cow;

-- 15. Which month had the highest number of orders?
select * from orders;
select *,month(order_date) from orders;
with  data as (
select month(order_date) as 'monuth' ,count(*) as 'xcv' from orders group by monuth order by monuth asc)
select sum(xcv) from data;


-- 22. How many unique customers placed at least one order?
select count(*) from orders;
select count(*) from order_items;

select customer_id,count(*) as 'k' from orders group by customer_id HAVING count(*) >=1 order by k DESC;




















