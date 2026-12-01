-- Customer Shopping Behaviour Analysis
-- Table: customer
-- Grain: one row = one customer, not one order.
-- previous_purchases is a stored count. These queries cannot rebuild an order history.
--
-- Bands used here match the notebook and cleaned_customer.csv:
--   age_group
--     Young Adult   18-29
--     Adult         30-44
--     Middle-aged   45-59
--     Senior        60-70
--   customer_segment, from previous_purchases
--     Light      1-15
--     Regular   16-30
--     Frequent  31-50
--
-- Product ratings only run from about 3.63 to 3.86, so products are ranked by revenue.

-- Q1. Customers, average spend, and revenue by gender
-- Average spend is almost the same. The revenue gap follows the number of customers.
SELECT gender,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue
FROM customer
GROUP BY gender
ORDER BY revenue DESC;

-- Q2. Discounted purchases at or above the average purchase amount
-- Discounts are recorded only on male customers in this file.
-- This returns one row per matching customer (839 rows).
SELECT customer_id,
       gender,
       purchase_amount
FROM customer
WHERE discount_applied = 'Yes'
  AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customer)
ORDER BY purchase_amount DESC;

-- Q3. Top 5 products by revenue
-- Average rating is shown for context. It is too close across products to use as the rank.
SELECT item_purchased,
       COUNT(*) AS customers,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue,
       ROUND(AVG(review_rating)::numeric, 2) AS avg_rating
FROM customer
GROUP BY item_purchased
ORDER BY revenue DESC
LIMIT 5;

-- Q4. Customers, average spend, and revenue by shipping type
SELECT shipping_type,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue
FROM customer
GROUP BY shipping_type
ORDER BY revenue DESC;

-- Q5. Customers, average spend, and revenue by subscription status
-- Subscribers do not spend more per purchase than everyone else.
SELECT subscription_status,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue
FROM customer
GROUP BY subscription_status
ORDER BY revenue DESC;

-- Q6. Five products with the highest discount rate
-- Rates differ by product (about 33% to 50%). Customer counts are similar, so the rate is readable.
SELECT item_purchased,
       COUNT(*) AS customers,
       ROUND(
           100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)
           / COUNT(*),
           2
       ) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;

-- Q7. Customers by past-purchase segment
-- Light 1-15, Regular 16-30, Frequent 31-50.
-- A rule of "loyal = more than 10" put most of the file in one bucket.
-- The smallest previous_purchases value in this file is 1, so there is no first-time buyer.
-- GROUP BY 1 uses the CASE result. The table also has a customer_segment column with the same bands.
SELECT CASE
           WHEN previous_purchases BETWEEN 1 AND 15 THEN 'Light'
           WHEN previous_purchases BETWEEN 16 AND 30 THEN 'Regular'
           WHEN previous_purchases BETWEEN 31 AND 50 THEN 'Frequent'
       END AS customer_segment,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue
FROM customer
GROUP BY 1
ORDER BY MIN(previous_purchases);

-- Q8. Top 3 products in each category by number of customers
-- Outerwear has only jacket and coat, so that category returns two rows.
WITH item_counts AS (
    SELECT category,
           item_purchased,
           COUNT(*) AS customers,
           ROUND(SUM(purchase_amount)::numeric, 2) AS revenue,
           ROW_NUMBER() OVER (
               PARTITION BY category
               ORDER BY COUNT(*) DESC, SUM(purchase_amount) DESC
           ) AS item_rank
    FROM customer
    GROUP BY category, item_purchased
)
SELECT item_rank,
       category,
       item_purchased,
       customers,
       revenue
FROM item_counts
WHERE item_rank <= 3
ORDER BY category, item_rank;

-- Q9. Subscription and discount by gender
-- No woman in this file has a subscription or a discount.
-- Every subscriber has a discount. Some men have a discount without a subscription.
SELECT gender,
       subscription_status,
       discount_applied,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue
FROM customer
GROUP BY gender, subscription_status, discount_applied
ORDER BY gender, subscription_status, discount_applied;

-- Q10. Customers, average spend, and revenue by age group
-- Revenue follows how many customers are in the band. Average spend stays near $60.
SELECT age_group,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue
FROM customer
GROUP BY age_group
ORDER BY revenue DESC;

-- Q11. Revenue and customers by purchase cadence
-- Fortnightly and Bi-Weekly are combined as Every 2 weeks.
-- Quarterly and Every 3 Months are combined as Quarterly.
SELECT purchase_cadence,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend,
       ROUND(SUM(purchase_amount)::numeric, 2) AS revenue
FROM customer
GROUP BY purchase_cadence
ORDER BY revenue DESC;
