USE Portfolio_project
--Sales Performance Analysis

--Q1 •	What is the total revenue?
SELECT SUM(total_amount) FROM orders

--Q2 •	What is the average order value?
SELECT AVG(total_amount) Average_order_value FROM orders

--Q3 •	How do sales change over time (daily / monthly)?
--Q4 •	Which months or days have the highest sales?
SELECT DATENAME(MONTH,order_date) Month_time ,SUM(total_amount) total_revenue FROM orders
GROUP BY DATENAME(MONTH,order_date)
ORDER BY SUM(total_amount) DESC

SELECT DATENAME(D,order_date) Month_time ,SUM(total_amount) total_revenue FROM orders
GROUP BY DATENAME(DAY,order_date)
ORDER BY SUM(total_amount) DESC


--Q5 •  Which products generate the most revenue?
SELECT p.product_name, SUM(total_amount) FROM orders o 
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY SUM(total_amount) DESC

--Q6 •  Which products sell the most quantity?
SELECT p.product_name, SUM(qantity) FROM orders o 
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY SUM(qantity) DESC

--Q7 •  What products perform poorly?
SELECT p.product_name, SUM(qantity) FROM orders o 
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY SUM(qantity) ASC

SELECT p.product_name, SUM(total_amount) FROM orders o 
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY SUM(total_amount) ASC

--Q8•  Which cities or states have the highest sales?
SELECT c.city,SUM(o.total_amount) FROM orders o
JOIN customers c
ON o.customer_id=c.customer_id
GROUP BY c.city


--Q9•  Which countries generate the most revenue?
SELECT c.country,SUM(o.total_amount) FROM orders o
JOIN customers c
ON o.customer_id=c.customer_id
GROUP BY c.country 
ORDER BY SUM(o.total_amount) DESC

--Q10•  What is the average quantity per order?
SELECT AVG(qantity) FROM orders

--Q10•  What order statuses are most common?
SELECT order_status ,COUNT(order_status) FROM orders
GROUP BY order_status
ORDER BY COUNT(order_status) DESC

--Q11•  What percentage of orders are completed vs cancelled?

SELECT order_status,COUNT(*)*100 / (SELECT COUNT(*)FROM orders) FROM orders
WHERE order_status = 'Delivered'
OR
order_status = 'Cancelled'
GROUP BY order_status;


--Q11 •  What is the average shipping cost per order?
SELECT AVG(shipping_cost) FROM orders

--Q12 •  Does shipping cost affect total order value?
SELECT AVG(shipping_cost) Average_shipping_cost,
AVG(total_amount) Total_amount
FROM orders

SELECT MAX(shipping_cost) FROM orders


SELECT 
CASE 
	WHEN shipping_cost<= 5 THEN 'LOW SHIPPING'
	WHEN shipping_cost BETWEEN 5 AND 10 THEN 'MEDIUM SHIPPING'
	WHEN shipping_cost >10 THEN 'HIGH SHIPPING'
	
END shipping_category,
AVG(total_amount) avg_of_orders,
COUNT(*) number_orders

FROM orders
GROUP BY 
CASE
	WHEN shipping_cost<= 5 THEN 'LOW SHIPPING'
	WHEN shipping_cost BETWEEN 5 AND 10 THEN 'MEDIUM SHIPPING'
	WHEN shipping_cost >10 THEN 'HIGH SHIPPING'
END
ORDER BY AVG(total_amount) DESC


--Q13 •	Which payment methods are most used?
--Q14 •	Do some payment methods lead to higher order values?
SELECT p.payment_method,COUNT(*) no_of_orders FROM orders o
JOIN dim_payments_table p
ON o.payment_method_id=p.payment_method_id
GROUP BY p.payment_method
ORDER BY COUNT(*) DESC


--Q15 •  What percentage of revenue is tax?
SELECT 
(SUM(tax)/SUM(total_amount))*100
FROM orders

--Q16 •  What percentage is shipping cost?
SELECT 
(shipping_cost/total_amount)*100 FROM orders


SELECT 
CASE 
    WHEN shipping_cost < 5 THEN 'LOW SHIPPING'
    WHEN shipping_cost BETWEEN 5 AND 10 THEN 'MEDIUM SHIPPING'
    ELSE 'HIGH SHIPPING'
END AS shipping_category,
AVG(shipping_cost/total_amount)* 100 AS avg_shipping_percentage
FROM orders
GROUP BY 
CASE 
    WHEN shipping_cost < 5 THEN 'LOW SHIPPING'
    WHEN shipping_cost BETWEEN 5 AND 10 THEN 'MEDIUM SHIPPING'
    ELSE 'HIGH SHIPPING'
END;

SELECT AVG(shipping_cost) FROM orders
--Q18 Customer with the highest total revenue and incur the most shipping cost 
SELECT c.customer_name,
SUM(total_amount) total_revenue,
SUM(shipping_cost) total_shipping_cost,
(SUM (shipping_cost)* 100)/SUM (total_amount) shipping_percentage
FROM orders o
JOIN customers c
ON c.customer_id=o.customer_id
GROUP BY c.customer_name



SELECT p.product_name,MAX(o.total_amount) FROM orders o
JOIN products p
ON o.product_id=p.product_id
JOIN customers c ON
o.customer_id=c.customer_id
GROUP BY p.product_name

SELECT p.category,SUM(o.total_amount) FROM orders o
JOIN products p
ON o.product_id=p.product_id
GROUP BY p.category

SELECT COUNT(*) FROM orders o
JOIN products p
ON p.product_id=o.product_id
WHERE p.category='Home & Kitchen'

SELECT DISTINCT product_name FROM products
SELECT DISTINCT category FROM products
SELECT * FROM products
SELECT * FROM orders


ALTER TABLE products
ADD new_category VARCHAR(50);

UPDATE products
SET new_category=

CASE
	WHEN product_name IN ('Bluetooth Speaker','Wireless Earbuds', 'Smartwatch', 'Action Camera',
	'Mechanical Keyboard','LED Desk Lamp','Power Bank 20000mAh','hDMI Cable 2m','Drone Mini',
	'Memory Card 128GB','Projector Mini','Smart Light Bulb',
	'Graphic Tablet','4K Monitor','Noise Cancelling Headphones','Car Charger',
	'External HDD 2TB','USB-C Charger','Router','Wireless Charger',
	'Webcam Full HD','Portable SSD 1TB','Microphone','Smartphone Case') THEN 'Electronics' 

	WHEN product_name IN ('Children''s Book','Novel Bestseller') THEN 'Books'

	WHEN product_name IN ('Office Chair', 'Desk Organizer', 'Phone Tripod',
	'Laptop Sleeve', 'Desk Plant','Vacuum Cleaner','Water Bottle',
	'Instant Pot','Electric Kettle','Cookware Set','Air Fryer') THEN  'Home & Kitchen'

	WHEN product_name IN ('Kids Toy Car','Board Game','Gaming Mouse','Puzzle 1000pc'
	) THEN 'Toys & Games'

	WHEN product_name IN ('Running Shoes', 'Fitness Band', 'Yoga Mat') THEN 'Sports & Outdoors'

	WHEN product_name IN ('Jeans', 
'Sunglasses', 
'Backpack','T-Shirt','Dress Shirt','Winter Jacket'
) THEN 'Clothing'
END;

ALTER TABLE products
DROP COLUMN category

SELECT  SUM(o.total_amount) FROM orders o


ALTER TABLE products
ADD unit_price DECIMAL(10,2)


SELECT * FROM products
SELECT * FROM orders
UPDATE p
SET p.unit_price=o.unit_price
FROM orders o
JOIN products p
ON o.product_id=p.product_id

ALTER TABLE orders
DROP COLUMN unit_price

SELECT p.category ,SUM(p.unit_price) FROM products p
JOIN orders o
ON p.product_id=o.product_id
GROUP BY p.category
select * from Amazon

UPDATE o
SET o.brand = a.Brand
 FROM orders o
JOIN Amazon a
ON a.OrderID=o.order_id
