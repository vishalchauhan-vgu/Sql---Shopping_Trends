-- create the database
create database shoping;

-- create table 

CREATE TABLE shopping_trends(
    customer_id INT,
    age INT,
    gender VARCHAR(20),
    item_purchased VARCHAR(100),
    category VARCHAR(50),
    purchase_amount_usd INT,
    location VARCHAR(100),
    size VARCHAR(10),
    color VARCHAR(50),
    season VARCHAR(20),
    review_rating DECIMAL(3,1),
    subscription_status VARCHAR(10),
    shipping_type VARCHAR(50),
    discount_applied VARCHAR(10),
    promo_code_used VARCHAR(10),
    previous_purchases INT,
    payment_method VARCHAR(50),
    frequency_of_purchases VARCHAR(50)
);

-- How many total customers are present in the dataset?
SELECT COUNT(*) AS total_customer
FROM shopping_trends;

-- Q2- What is the average purchase amount (USD)?
SELECT
	AVG(purchase_amount_usd) AS average_purchase_usd
	FROM shopping_trends;

-- Q3- How many unique product categories are there?
SELECT 
	COUNT( DISTINCT category ) AS Unique_Product_category
	FROM shopping_trends;

-- Q4- Which gender has made more purchases?
SELECT gender ,
		COUNT(*) as highest_gender_purchase
		FROM shopping_trends
        GROUP BY gender
        ORDER BY highest_gender_purchase DESC;
        
-- Q5- What is the most frequently purchased item?
SELECT item_purchased ,
		COUNT(*) AS most_purchased_item
        FROM shopping_trends
        GROUP BY item_purchased
        ORDER BY most_purchased_item DESC;
        
-- Q6- Which product category generates the highest total revenue?
SELECT category , 
		SUM(purchase_amount_usd) AS highest_revenue
        FROM shopping_trends
        GROUP BY category
        ORDER BY highest_revenue DESC LIMIT 1;
        
-- Q7- Which age group spends the most on average?
SELECT 
CASE 
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 30 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN  '46-55'
    ELSE '56+'
END AS age_group,
AVG(purchase_amount_usd) as avg_spending
FROM shopping_trends
GROUP BY age_group
ORDER BY avg_spending DESC;

-- Q8- Are discounts actually increasing purchase amounts?
SELECT discount_applied,
		COUNT(*) AS total_orders,
        AVG(purchase_amount_usd) AS avg_purchase,
        SUM(purchase_amount_usd) AS total_revenue
        FROM shopping_trends
        GROUP BY discount_applied;
        
-- Q9- Does promo code usage affect purchase frequency?
SELECT promo_code_used,
		COUNT(*) AS total_customer,
        AVG(previous_purchases) AS avg_purchase,
        SUM(previous_purchases) AS total_purchase
        FROM shopping_trends
        GROUP BY promo_code_used;
        
-- Q10- Find customers who made more purchases than average
SELECT customer_id , previous_purchases
		FROM shopping_trends
        WHERE previous_purchases > (
        SELECT AVG(previous_purchases) FROM shopping_trends
        );



    
			