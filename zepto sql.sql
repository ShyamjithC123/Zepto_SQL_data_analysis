
SELECT * FROM zepto;

--data exploration
SELECT COUNT(*) FROM zepto;

--sample data
SELECT * FROM zepto
LIMIT 10;

--null values
SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountpercent IS NULL
OR
availablequantity IS NULL
OR
discountedsellingprice IS NULL
OR
weightingrms IS NULL
OR
outofstock IS NULL
OR
quantity IS NULL
;

--defferent product categories
SELECT DISTINCT category FROM zepto
GROUP BY category;

--products in stock vs. out of stock
SELECT outofstock, COUNT(*) FROM zepto
GROUP BY outofstock;

--product names present multiple times
SELECT name, COUNT(sku_id) FROM zepto
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;

--Data Cleaning:
--product with price = 0 
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedsellingprice = 0;

--then delete that row
DELETE FROM zepto
WHERE mrp = 0;

--convert paise to rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice /100.0;

SELECT mrp, discountedsellingprice FROM zepto;

--01. Find the top 10 best value products based on the discount percentage
SELECT name, mrp, discountedsellingprice FROM zepto
ORDER BY discountedsellingprice DESC
LIMIT 10;

--02. What are the products with high mrp but out of stock
SELECT name, mrp FROM zepto
WHERE outofstock = TRUE and mrp > 300
ORDER BY mrp DESC;

--03. Calculated estimated revenue for each category
SELECT category,
SUM(discountedsellingprice * availablequantity) as total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--04. Find all products where mrp is > 500 and discount is < 10%
SELECT name, mrp, discountpercent FROM zepto
WHERE mrp > 500 and discountpercent < 10
ORDER BY mrp DESC, discountpercent DESC;

--05. Identify the top 5 categories offering the highest average discount percentage
SELECT category,
ROUND(AVG(discountpercent),2) as highest_avg_percentage
FROM zepto
GROUP BY category
ORDER BY highest_avg_percentage DESC
LIMIT 5;

--06. Find the price per gram for products above 100g and sort by best value
SELECT name, discountedsellingprice, weightingrms,
ROUND(discountedsellingprice/weightingrms,2) as price_per_grm
FROM zepto
WHERE weightingrms >= 100;

--07. Group the products into categories like low, medium, bulk
SELECT name, weightingrms,
CASE 
	WHEN  weightingrms < 1000 THEN 'low'
	WHEN  weightingrms < 5000 THEN 'medium'
	ELSE 'bulk'
	END as weight_category
FROM zepto;

--08. What is the total inventory weight per category
SELECT category,
SUM(weightingrms * availablequantity) as total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;











