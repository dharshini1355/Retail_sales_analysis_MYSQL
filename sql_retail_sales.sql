use retail;
CREATE TABLE retail_sales
(
    transaction_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
	price_per_unit FLOAT,
    quantity INT,
    cogs FLOAT,
    total_sale FLOAT
);
DESCRIBE retail_sales;
select * from  retail_sales;


-- ========Data Cleaning=========

select * from retail_sales where 
	transaction_id is null 
	or sale_date is null 
	or sale_time is null
    or customer_id is null
    or gender is null
    or age is null
    or category is null
    or price_per_unit is null
    or quantity is null
    or cogs is null
    or total_sale is null;
    
    -- ==========================================================================================================================
    -- remove the null values--
    
    delete from retail_sales where 
	transaction_id is null 
	or sale_date is null 
	or sale_time is null
    or customer_id is null
    or gender is null
    or age is null
    or category is null
    or price_per_unit is null
    or quantity is null
    or cogs is null
    or total_sale is null;
    
    select * from retail_sales;
    
    
    -- need to replace M ---> male and F---> female 
    
    select distinct gender from retail_sales;
    update retail_sales set gender ='Male' where gender ='M';
    update retail_sales set gender='Female' where gender='F';
    
    
    -- *************************************************************
    -- analysis and solving business question 
    -- ****************************************************************
    
    
    -- sales on the particular date for eg (dec 13 2022)
    
    select * from retail_sales where sale_date ='2022:12:13';
    

-- Q2. Retrieve all transactions where the category is
-- Clothing, quantity sold is greater than 3,
-- and the transaction occurred in November 2022

	select * from retail_sales where category ='Clothing' and quantity >2
    and sale_date >='2022-10-31'
    and sale_date <'2022-12-01'
    order by quantity desc;
    
    
-- Q3. Calculate total sales revenue and the total number
-- of transactions for each product category.

select category,sum(total_sale)as total_sales_revenue ,
count(transaction_id) as transaction_per_product 
from retail_sales group by category;


-- Q4. Find the average age of customers who purchased
-- products from the Beauty category.

select round(avg(age),2)as average_age from retail_sales where category='Beauty';


-- Q5. Retrieve all transactions where total sales
-- exceeded 1000.
select * from retail_sales where total_sale >=1000 order by total_sale ;


-- Q6. Calculate the total number of transactions
-- made by each gender in each product category.
select Category,gender,count(transaction_id)as tot_transaction
from retail_sales group by Category,gender;


-- Q7. Calculate total monthly sales for each year
-- and identify the best-selling month in each year.
with monthly_sales as(
	select extract(year from sale_date )as year,extract(month from sale_date )as month,
    sum(total_sale) as total_sales ,
    rank() over(partition by extract(year from sale_date )order by sum(total_sale) desc )as rnk
    from retail_sales group by 1,2 )
    select * from monthly_sales where rnk=1;


-- Q8. Identify the top 5 customers based on
-- their highest total sales.
select customer_id ,sum(total_sale)as total_order 
from retail_sales group by customer_id 
order by sum(total_sale) desc limit 5;

select* from retail_sales;
-- Q9. Calculate the number of unique customers
-- who purchased products from each category.
select  Category,count(distinct(customer_id))as no_uniq_customers 
from retail_sales group by category; 


-- Q10. Categorize transactions into Morning, Afternoon,
-- and Evening shifts and count the orders in each shift.
-- Morning: Before 12:00 PM , Afternoon: 12:00 PM to before 6:00 PM , Evening: 6:00 PM onward

select
	case
		when sale_time <'12:00:00' then 'morning'
        		when sale_time <'18:00:00' then 'afternoon'
                else 'evening' end as shift ,
                count(*)as total_orders
                from retail_sales 
                group by shift
                order by total_orders desc;