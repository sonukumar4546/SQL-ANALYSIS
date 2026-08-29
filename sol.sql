use ecommerce_db;

-- How many products exist per category?
select c.category_name,count(product_name) from categories as c inner join products as p on c.category_id=p.category_id group by c.category_name;


-- 6. Which category has the highest average product price?
select c.category_name, avg(price) from categories as c inner join products as p on c.category_id=p.category_id group by c.category_name order by avg(price) desc limit 1 ;

 
-- 7. Which category has the highest average profit margin (price − cost)?
select c.category_name, avg(price- cost) as 'profit'  from categories as c inner join products as p on c.category_id=p.category_id group by c.category_name order by profit desc ;

 
--  8. What are the top 10 most expensive products?-- 
select product_name, price from products as p order by price desc limit 10;

-- 9. Which 10 products have the lowest stock quantity?
select product_name, stock_quantity from products as p order by stock_quantity asc limit 10;

SELECT `products`.`product_id`,
    `products`.`product_name`,
    `products`.`category_id`,
    `products`.`price`,
    `products`.`cost`,
    `products`.`stock_quantity`
FROM `ecommerce_db`.`products`;


--                                                order 
-- 11. How many total orders are there, and what's the breakdown by order_status (delivered/cancelled/pending etc.)?

select order_status, count(*) as k,
sum(count(*)) over(order by count(*) desc ) as 'running total'  from orders group by order_status;

select order_status, count(*) as k
 from orders group by order_status order by k desc ;

SELECT 
    order_status, 
    COUNT(*) AS status_count,
    SUM(COUNT(*)) OVER() AS grand_total
FROM orders 
GROUP BY order_status
ORDER BY status_count DESC;

-- 12  What percentage of orders are cancelled?

select ((count(order_status)* 100.00) / (select count(*) from orders)) as `percentage`   from orders  where order_status = 'cancelled';

-- 13. Which payment method is used the most?

SELECT `orders`.`order_id`,
    `orders`.`customer_id`,
    `orders`.`order_date`,
    `orders`.`order_status`,
    `orders`.`payment_method`,
    `orders`.`shipping_city`,
    `orders`.`shipping_state`
FROM `ecommerce_db`.`orders`;
select payment_method , count(*) from orders group by payment_method order by count(*) desc limit 1;
select payment_method , count(*),
sum(count(*)) over (order by count(*) desc)  from orders group by payment_method;


-- 14. What is the average number of items per order?
SELECT `order_items`.`order_item_id`,
    `order_items`.`order_id`,
    `order_items`.`product_id`,
    `order_items`.`quantity`,
    `order_items`.`unit_price`,
    `order_items`.`discount_pct`
FROM `ecommerce_db`.`order_items`;

select order_id,count(order_item_id) from  order_items as oi group by order_id ;


--  15. Which month had the highest number of orders?
 
select month(order_date) as 'gg' , count(order_id) as `fhhgh` from orders group by gg;

-- 16. What is the total revenue (using quantity * unit_price * (1 - discount_pct/100))?

select sum(( quantity * unit_price *(100 - discount_pct)) /100) as `jj` from order_items; 

--  second highest un it price 

select max(unit_price) from order_items where unit_price
 =
(
   select max(unit_price) from order_items
 );


--   -- 17. What is the average order value?


SELECT 
    oi.order_id,
    sum((oi.quantity * oi.unit_price * (100 - oi.discount_pct)) / 100) AS `hhgjh`
FROM
    order_items AS `oi`
        INNER JOIN
    orders AS `o` ON oi.order_id = o.order_id
GROUP BY oi.order_id;

--   18. Which product generates the most revenue?

SELECT `order_items`.`order_item_id`,
    `order_items`.`order_id`,
    `order_items`.`product_id`,
    `order_items`.`quantity`,
    `order_items`.`unit_price`,
    `order_items`.`discount_pct`
FROM `ecommerce_db`.`order_items`;


SELECT `products`.`product_id`,
    `products`.`product_name`,
    `products`.`category_id`,
    `products`.`price`,
    `products`.`cost`,
    `products`.`stock_quantity`
FROM `ecommerce_db`.`products`;


SELECT 
    p.product_name,
    SUM((oi.quantity * oi.unit_price * (100 - oi.discount_pct)) / 100) AS `hhgjh`
FROM
    products AS `p`
        INNER JOIN
    order_items AS `oi` ON oi.product_id = p.product_id  group by  p.product_name order by hhgjh desc limit 1 ; 
    
    
select distinct(product_name) from products;  -- 80 
select count(*) from products;  -- 80


-- 19. Which category generates the most revenue?

SELECT 
    c.category_name,
    SUM((quantity * unit_price * (100 - discount_pct)) / 100) AS `hhgjh`
FROM
    products AS `p`
        INNER JOIN
    order_items AS `oi` ON oi.product_id = p.product_id  
    inner join categories AS `c` on  p.category_id =c.category_id 
    group by  c.category_name order by hhgjh desc limit 1; 




-- 20. What's the monthly revenue trend — is it growing, flat, or seasonal?

SELECT 
    YEAR(order_date),
    MONTH(order_date),
    SUM((quantity * unit_price * (100 - discount_pct)) / 100) AS `hhgjh`,
    LAG(SUM((quantity * unit_price * (100 - discount_pct)) / 100)) over( ORDER BY YEAR(o.order_date) asc , MONTH(o.order_date) asc) AS `SSS` ,
     ROUND(
        (SUM((quantity * unit_price * (100 - discount_pct)) / 100) - LAG(SUM((quantity * unit_price * (100 - discount_pct)) / 100), 1) OVER (ORDER BY YEAR(o.order_date) asc , MONTH(o.order_date) asc)) 
        / LAG(SUM((quantity * unit_price * (100 - discount_pct)) / 100), 1) OVER (ORDER BY YEAR(o.order_date) asc , MONTH(o.order_date) asc) * 100, 
        2
    ) AS mom_growth_pct
FROM
    orders AS `o`
        INNER JOIN
    order_items AS `oi` ON oi.order_id = o.order_id
GROUP BY YEAR(order_date) , MONTH(order_date)
ORDER BY YEAR(o.order_date) asc, MONTH(o.order_date) asc ;


--  CUSTOMER 


-- 22. How many unique customers placed at least one order?

SELECT  count( distinct(c.customer_id)) FROM  customers  as `c` inner join orders as `o` on c.customer_id= o.customer_id ; 
select count(distinct(customer_id)) from orders;
select count(*) from orders;
select count(*) from customers;
SELECT `orders`.`order_id`,
    `orders`.`customer_id`,
    `orders`.`order_date`,
    `orders`.`order_status`,
    `orders`.`payment_method`,
    `orders`.`shipping_city`,
    `orders`.`shipping_state`
FROM `ecommerce_db`.`orders`;


SELECT `customers`.`customer_id`,
    `customers`.`first_name`,
    `customers`.`last_name`,
    `customers`.`email`,
    `customers`.`gender`,
    `customers`.`city`,
    `customers`.`state`,
    `customers`.`signup_date`
FROM `ecommerce_db`.`customers`;


-- 23. Which 10 customers have placed the most orders?
SELECT 
    c.customer_id, c.first_name, c.last_name, COUNT(*)
FROM
    customers AS `c`
        INNER JOIN
    orders AS `o` ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.first_name , c.last_name
ORDER BY COUNT(*) DESC;

 -- 24. Which state/city has the most customers?

select state,count(*) from customers group by state order by count(*) desc;

--  25. What does the monthly new-signup trend look like?
 SELECT 
        YEAR(c.signup_date) AS signup_year,
        MONTH(c.signup_date) AS signup_month,
        count(*),
        sum(count(*)) over (order by YEAR(c.signup_date) asc,  MONTH(c.signup_date) asc) as `jhgbjk`
        
    FROM customers AS c
    GROUP BY 
        YEAR(c.signup_date), 
        MONTH(c.signup_date)
        order by signup_year asc, signup_month asc ;

-- 26. Which  customers have never placed an order? (customers with 0 rows in orders)

SELECT 
    (count(distinct(c.customer_id))  / (select count(*)  from customers)) *100  as `per`
FROM
    customers AS `c`
        left JOIN
    orders AS `o` ON  o.customer_id = c.customer_id
    where o.order_id is null; -- why is gives 0 output ?? check my error if there
    
    SELECT 
    COUNT(DISTINCT c.customer_id)
FROM customers AS c
left JOIN orders AS o 
    ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;  -- Returns 1
    
    
SELECT 
    COUNT(DISTINCT (customer_id))
FROM
    orders;-- 399 output

SELECT 
    COUNT(DISTINCT (customer_id))
FROM
    customers;  -- 400 output


-- 27. What percentage of payments are failed vs success?

SELECT `payments`.`payment_id`,
    `payments`.`order_id`,
    `payments`.`payment_date`,
    `payments`.`amount`,
    `payments`.`payment_status`
FROM `ecommerce_db`.`payments`;

SELECT 
    COUNT(*) AS total_payment,
    SUM(CASE WHEN payment_status = 'Refunded' THEN 1 ELSE 0 END) refunded_count,
    SUM(CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) AS sucess_count,
    SUM(CASE WHEN payment_status NOT IN ('Refunded', 'Success') THEN 1 ELSE 0 END) AS other_count
FROM payments;
SELECT 
    * ,
  (CASE WHEN payment_status = 'Refunded' THEN 1 ELSE 0 END) refunded_count,
    (CASE WHEN payment_status = 'Success' THEN 1 ELSE 0 END) AS sucess_count,
   (CASE WHEN payment_status NOT IN ('Refunded', 'Success') THEN 1 ELSE 0 END) AS other_count
FROM payments;


-- 29. What is the distribution of ratings (1–5)? Is it skewed toward high or low?
SELECT `reviews`.`review_id`,
    `reviews`.`product_id`,
    `reviews`.`customer_id`,
    `reviews`.`rating`,
    `reviews`.`review_date`,
    `reviews`.`review_text`
FROM `ecommerce_db`.`reviews`;

SELECT 
    rating, COUNT(*),
     round(( count(*) / (select count(*) from reviews)  *100),2)  as `jyf`,
     sum( round(( count(*) / (select count(*) from reviews)  *100),2)) over (order by count(*) desc) as `jhfv`
FROM
    reviews
GROUP BY rating
ORDER BY COUNT(*) DESC;

--  Which products have the highest average rating (with at least 3 reviews)?
SELECT `reviews`.`review_id`,
    `reviews`.`product_id`,
    `reviews`.`customer_id`,
    `reviews`.`rating`,
    `reviews`.`review_date`,
    `reviews`.`review_text`
FROM `ecommerce_db`.`reviews` order by product_id asc;
SELECT P.product_id,
    p.product_name, 
    COUNT(*),
    AVG(rating) AS `jhg`,
    SUM(COUNT(*)) OVER(ORDER  BY  p.product_id asc) AS `JHF` 
FROM
    products AS `p`
        INNER JOIN
    reviews AS `r` ON p.product_id = r.product_id
GROUP BY p.product_id,p.product_name
HAVING COUNT(*) >= 3;





-- dence rank price products
select product_name,price,
dense_rank() over(order by price desc)  as `hf`
from products;



