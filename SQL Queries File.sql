
/* --------------------------------------------------------------------------
   TASK 1 - IMPORT THE CLEANED DATASET INTO SQL
   -------------------------------------------------------------------------- */
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

CREATE TABLE ecommerce_sales (
    row_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    state VARCHAR(100),
    country VARCHAR(100),
    market VARCHAR(50),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(100),
    product_name TEXT,
    sales DECIMAL(15,2),
    quantity INT,
    discount DECIMAL(8,4),
    profit DECIMAL(15,2) NULL,
    shipping_cost DECIMAL(15,2),
    order_priority VARCHAR(50),
    `year` INT
);

select * from cleaned_dataset;

/* --------------------------------------------------------------------------
   TASK 2 - SQL QUERIES SOLUTION
   -------------------------------------------------------------------------- */

-- Q1. Top 10 profitable products
select  product_name,  sum(profit) as  total_profit
from cleaned_dataset group by product_name
order by total_profit desc limit 10;


-- Q2. Top 10 customers by sales
select customer_name, sum(sales) as total_sales from cleaned_dataset
group by customer_name order by total_sales desc limit 10;


-- Q3. Region-wise total sales
select region, sum(sales) as total_sales 
from cleaned_dataset group by region order by total_sales desc;


-- Q4. Category-wise average profit
select category, round(avg(profit),2) as average_profit
from cleaned_dataset group by category order by average_profit desc;



-- Q5. Highest discount category

select category, round(avg(discount)* 100 , 2) as average_discount_percentage
from cleaned_dataset group by category order by average_discount_percentage desc;


-- Q6. Orders with negative profit
select order_id , sum(sales) as total_sales, sum(profit) as total_profit
from cleaned_dataset group by order_id 
having sum(profit) < 0 
order by total_profit asc;



-- Q7. Monthly sales trend
select date_format(order_date, '%Y-%m') as sales_month,
round(sum(sales),2) as Monthly_sales
from cleaned_dataset  
group by date_format(order_date, '%Y-%m') 
order by sales_month;



-- Q8. Market-wise revenue analysis
SELECT market, ROUND(SUM(sales), 2) AS total_revenue
FROM cleaned_dataset  
GROUP BY market
ORDER BY total_revenue DESC;




-- Q9. Top-performing sub-categories
SELECT sub_category, SUM(sales) AS total_sales, SUM(profit) AS total_profit
FROM cleaned_dataset GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 10;



-- Q10. Ship mode usage analysis

SELECT ship_mode, COUNT(DISTINCT order_id) AS total_orders,
ROUND( COUNT(DISTINCT order_id) * 100.0 /
(SELECT COUNT(DISTINCT order_id)
FROM cleaned_dataset), 2) AS usage_percentage
FROM cleaned_dataset
GROUP BY ship_mode
ORDER BY total_orders DESC;


/* ============================================================
   TASK 3 - SHORT INSIGHTS BASED ON SQL ANALYSIS
   ============================================================

   1. Which market generates the highest revenue?
      APAC generates the highest revenue of approximately
      $3.58M (28.4%), followed by EU ($2.94M) and US ($2.30M).

   2. Which categories are least profitable?
      Furniture is the least profitable category, with a
      profit margin of 7%. Tables sub-category records
      an approximate loss of $64K.

   3. Which shipping mode is most commonly used?
      Standard Class is the most commonly used shipping mode,
      accounting for 60% of all order lines, followed by
      Second Class (20.1%).

   4. Where do most business losses come from?
      Approximately 12,537 order lines generate total losses
      of around $920K. Nearly 46% of loss-making lines have
      discounts of 50% or higher.

   5. Which product generates the highest profit?
      Canon imageCLASS 2200 Advanced Copier is the most
      profitable product, generating approximately $25.2K.

   6. Which region generates the highest sales?
      Central is the leading region, contributing 22.3%
      of total sales, followed by South (12.7%) and
      North (9.9%).

   BUSINESS RECOMMENDATIONS:
   - Reduce excessive discounts on Furniture and Tables.
   - Focus on high-revenue markets such as APAC, EU and US.
   - Review shipping costs for faster delivery options.
   - Improve pricing strategies for loss-making products.
   - Focus on high-profit categories such as Technology.

   CONCLUSION:
   SQL analysis shows that APAC is the leading market,
   Furniture needs profitability improvement, and Standard
   Class is the most preferred shipping mode. Better discount
   management and pricing strategies can improve profitability.

   ============================================================ */