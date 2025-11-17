use myntra;
select * from product;
# 1. Brand Report Card
select brand_tag from product;
# 2. Which product_category of any brand is sold the most?
select product_tag, sum(rating_count) as meenu from product group by product_tag order by meenu desc;
# 3. List top 5 brands which has sold most number of tshirts
select brand_name, sum(rating_count) as meenu from product where product_tag='tshirts' group by brand_name order by meenu desc limit 5;

# 5. List top 5 brands which has sold most number of jeans
select brand_name, sum(rating_count) as meenu from product where product_tag='jeans' group by brand_name order by meenu desc limit 5;
# 6. List top 5 brands which has sold most number of dresses
select brand_name, sum(rating_count) as meenu from product where product_tag='dresses' group by brand_name order by meenu desc limit 5;

# 7. Most popular product name listed in Myntra
SELECT product_name, COUNT(product_name) FROM products 
		GROUP BY product_name
		ORDER BY COUNT(product_name) desc;

# 8. Number of products sold for every rating (0 - 5)
select rating, sum(rating_count) as meenu from product group by rating order by meenu desc;

# 9. Number of products sold for every rating by bike
select Round(rating), sum(rating_count) as meenu from product where product_tag='tshirts' group by round(rating) order by meenu desc limit 5;

# 10. Number of products sold for every rating in tshirt category
select rating, sum(rating_count) as meenu from product where product_tag='tshirts' group by rating order by meenu desc limit 5;
