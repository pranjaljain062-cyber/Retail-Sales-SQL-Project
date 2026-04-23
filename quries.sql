--1. Total Sales, Profit, Orders, and Customers
SELECT sum(sales) as total_sales
from samplesuperstore1;

SELECT sum(profit) AS total_profit
from samplesuperstore1;

SELECT count(DISTINCT order_id) As total_orders
from samplesuperstore1;

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM samplesuperstore1;

--2. Sales and Profit by Region, Category, and Customer
SELECT region, sum(sales) As total_sales
from samplesuperstore1
GROUP by region
ORDER by total_sales DESC;

SELECT region, SUM(profit) AS total_profit
FROM samplesuperstore1
GROUP BY region
ORDER BY total_profit DESC;

SELECT region, COUNT(DISTINCT order_id) AS total_orders
FROM samplesuperstore1
GROUP BY region
ORDER BY total_orders DESC;

--3. Sales, Profit, and Discount by Category and Customer
SELECT category, sum(sales) as total_sales
from samplesuperstore1
group by category
ORDER by total_sales DESC;

SELECT category, SUM(profit) AS total_profit
FROM samplesuperstore1
GROUP BY category
ORDER BY total_profit DESC;

SELECT category, AVG(discount) AS avg_discount
FROM samplesuperstore1
GROUP BY category
ORDER BY avg_discount DESC;

--4. Top 10 Customers and Products by Sales and Profit
SELECT customer_name, sum(sales) as total_sales
from samplesuperstore1
GROUP by customer_name
order by total_sales DESC
limit 10;

SELECT customer_name, SUM(profit) AS total_profit
FROM samplesuperstore1
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;

SELECT customer_name, sum(profit) As total_profit
from samplesuperstore1
GROUP by customer_name
HAVING sum(profit)<0
ORDER by total_profit;

--5. Sales and Profit Trends by Year and Month

SELECT substr(order_date, -4, 4) AS year, SUM(sales)
FROM samplesuperstore1
GROUP BY substr(order_date, -4, 4)
ORDER BY year;

SELECT 
CAST(substr(order_date, 1, instr(order_date, '/') - 1) AS INTEGER) AS month,
SUM(sales) AS total_sales
FROM samplesuperstore1
GROUP BY month
ORDER BY month;

SELECT 
substr(order_date, -4, 4) AS year,
SUM(profit) AS total_profit
FROM samplesuperstore1
GROUP BY substr(order_date, -4, 4)
ORDER BY year;

--6. Top 10 Products by Sales and Profit

SELECT product_name, sum(sales) as total_sales
from samplesuperstore1
group by product_name
order by total_sales DESC
limit 10;

SELECT product_name, SUM(profit) AS total_profit
FROM samplesuperstore1
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

SELECT product_name, SUM(profit) AS total_profit
FROM samplesuperstore1
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit;

