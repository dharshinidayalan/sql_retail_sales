
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales
                 (
                     transactions_id INT PRIMARY KEY,
                     sale_date DATE,
                     sale_time	TIME,
                     customer_id	INT,
                     gender	VARCHAR(15),
                     age INT,
                     category VARCHAR(15),
                     quantiy INT,
                     price_per_unit FLOAT,
                     cogs	FLOAT,
                     total_sale FLOAT

);

SELECT * FROM retail_sales
LIMIT 10;

SELECT COUNT(*) FROM retail_sales;
--DATA CLEANING
SELECT * FROM retail_sales 
WHERE
transactions_id IS NULL
OR 
sale_date IS NULL
OR
sale_time IS NULL
OR
gender IS NULL
OR
category IS NULL
OR 
quantiy IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL;

DELETE FROM retail_sales 
WHERE
transactions_id IS NULL
OR 
sale_date IS NULL
OR
sale_time IS NULL
OR
gender IS NULL
OR
category IS NULL
OR 
quantiy IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL;

--DATA EXPLORATION

--HOW MANY SALES DO WE HAVE?
SELECT COUNT(*) as total_sale FROM retail_sales;

--HOW MANY CUSTOMERS DO WE HAVE?
SELECT COUNT(DISTINCT customer_id) as total_sale FROM retail_sales;

SELECT DISTINCT category AS total_sale FROM retail_sales;

--DATA ANALYSIS & BUSINESS KEY PROMBLEMS & ANSWERS

--MY ANALYSIS & FINSINGS 
--Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'
SELECT * FROM retail_sales
WHERE 
sale_date = '2022-11-05';

--q2. Write a SQL query to retrieve all transactions where the category is 
--clothing and the quantity sold is more than 4 in the month of Nov-2022
SELECT * FROM retail_sales 
WHERE 
category='Clothing'
AND
TO_CHAR(sale_date,'YYYY-MM')='2022-11'
AND
quantiy >= 4;

--q3. Write a SQL query to calculate the total sales of each category
SELECT 
category,
SUM(total_sale) as net_sale,
COUNT(*) as total_order
FROM retail_sales
GROUP BY 1;

--q4. Write an SQL query to find the average age of customers who purchased items in the 'beauty' category.
SELECT round(avg(age),2) as avg_age FROM retail_sales WHERE category='Beauty';

--q5. Write a SQL query to find all transactions where the total_sale is greater than 1000
SELECT * FROM retail_sales
WHERE total_sale > 1000;

--q6. Write a SQL query to find the total number of transactions (transaction_id) 
--made by each gender in each category
SELECT gender, category, COUNT(*) as totalnumber FROM retail_sales GROUP BY 1,2 ORDER BY 2;


--q7. Write a SQL query to calculate the average sale for each month. Find the best-selling month in each year.
select year, month,avg_sale from
(
    select
	extract(YEAR FROM sale_date)as year,
	extract(MONTH FROM sale_date)as month,
	avg(total_sale)as avg_sale,
	Rank () OVER(PARTITION BY EXTRACT(YEAR FROM sale_date)order by avg(total_sale)DESC)as rank
	from retail_sales
	group by 1,2	
)as t1
WHERE rank=1

--q8.write a SQL query to find the top 5 customers based on the highest total sales
select customer_id,sum(total_sale)as total_sales from retail_sales 
group by 1
order by 2 DESC
limit 5;

--q9.write as SQL query to find the number of  unique customers  who purchased items from each category
select category,count(distinct customer_id)as cnt_unique from retail_sales 
group by 1;

--q10.write a sql query to create each shift and number of orders
with hourly_sale as
(select * ,
case
when extract(hour from sale_time)<12 then 'morning'
when extract(hour from sale_time)between 12 and 17 then 'afternoon'
else 'evening'
end as shift
from retail_sales
)
select shift,count(*) as total_orders from hourly_sale
group by shift


--end of project