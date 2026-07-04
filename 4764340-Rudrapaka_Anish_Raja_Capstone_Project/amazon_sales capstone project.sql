-- amazon sales capstone project
-- name: rudrapaka anish raja
-- database: project_sales

/* Data Creation */

create database project_sales;

use project_sales;

create table amazon_sales (
    invoice_id varchar(30),
    branch varchar(5),
    city varchar(30),
    customer_type varchar(30),
    gender varchar(10),
    product_line varchar(100),
    unit_price decimal(10,2),
    quantity int,
    vat float,
    total decimal(10,4),
    date date,
    time time,
    payment_method varchar(30),
    cogs decimal(10,2),
    gross_margin_percentage float,
    gross_income decimal(10,4),
    rating float
);

alter table amazon_sales
add timeofday varchar(20),
add dayname varchar(10),
add monthname varchar(10);

update amazon_sales
set timeofday =
case
    when time between '00:00:00' and '11:59:59' then 'morning'
    when time between '12:00:00' and '16:59:59' then 'afternoon'
    else 'evening'
end;

update amazon_sales
set dayname = dayname(date),
    monthname = monthname(date);
    
    
    /* Business Questions  General Information*/
    -- Question 1
select count(distinct city) as city_count
from amazon_sales;

-- Question 2
select distinct branch, city
from amazon_sales;

-- Question 3
select count(distinct product_line) as product_line_count
from amazon_sales;

    /* Sales & Revenues */
 -- Question 4
select payment_method, count(*) as usage_count
from amazon_sales
group by payment_method
order by usage_count desc
limit 1;

-- Question 5
select product_line, sum(total) as total_sales
from amazon_sales
group by product_line
order by total_sales desc
limit 1;

-- Question 6
select monthname, sum(total) as monthly_revenue
from amazon_sales
group by monthname;

-- Question 7
select monthname, sum(cogs) as total_cogs
from amazon_sales
group by monthname
order by total_cogs desc
limit 1;

-- Question 8
select product_line, sum(total) as revenue
from amazon_sales
group by product_line
order by revenue desc
limit 1;

-- Question 9
select city, sum(total) as revenue
from amazon_sales
group by city
order by revenue desc
limit 1;

-- Question 10
select product_line, sum(vat) as total_vat
from amazon_sales
group by product_line
order by total_vat desc
limit 1;

   
	/* Performance Insight*/
-- Question 11
-- Q11 was placed in the last due to case function covering the entire script. 

-- Question 12
select branch, sum(quantity) as total_qty
from amazon_sales
group by branch
having sum(quantity) >
       (select avg(branch_qty)
        from (select sum(quantity) as branch_qty
              from amazon_sales
              group by branch) t);

    /* Customer Insight */
    
  -- Question 13
select gender, product_line, count(*) as cnt
from amazon_sales
group by gender, product_line
order by gender, cnt desc;

-- Question 14
select product_line, round(avg(rating),2) as avg_rating
from amazon_sales
group by product_line;

-- Question 15
select customer_type, sum(total) as revenue
from amazon_sales
group by customer_type
order by revenue desc
limit 1;

-- Question 16
select city, avg(vat) as avg_vat
from amazon_sales
group by city
order by avg_vat desc
limit 1;

-- Question 17
select customer_type, sum(vat) as total_vat
from amazon_sales
group by customer_type
order by total_vat desc
limit 1;

-- Question 18
select count(distinct customer_type) as customer_types
from amazon_sales;

-- Question 19
select count(distinct payment_method) as payment_methods
from amazon_sales;

-- Question 20
select customer_type, count(*) as freq
from amazon_sales
group by customer_type
order by freq desc
limit 1;

-- Question 21
select customer_type, count(*) as freq
from amazon_sales
group by customer_type
order by freq desc
limit 1;

-- Question 22
select gender, count(*) as count_gender
from amazon_sales
group by gender
order by count_gender desc
limit 1;

-- Question 23
select branch, gender, count(*) as count_gender
from amazon_sales
group by branch, gender;
  
    /* Time-Based Insight */
-- Question 24
select dayname, timeofday, count(*) as sales_count
from amazon_sales
group by dayname, timeofday;

-- Question 25
select timeofday, avg(rating) as avg_rating
from amazon_sales
group by timeofday
order by avg_rating desc
limit 1;

-- Question 26
select branch, timeofday, avg(rating) as avg_rating
from amazon_sales
group by branch, timeofday
order by branch, avg_rating desc;

-- Question 27
select dayname, avg(rating) as avg_rating
from amazon_sales
group by dayname
order by avg_rating desc
limit 1;

-- Question 28
select branch, dayname, avg(rating) as avg_rating
from amazon_sales
group by branch, dayname
order by branch, avg_rating desc;

-- Question 11

select 
    product_line,
    sum(total) as total_sales,
    case 
        when sum(total) > (
            select avg(product_sales)
            from (
                select sum(total) as product_sales
                from amazon_sales
                group by product_line
            ) avg_table
        )
        then 'good'
        else 'bad'
    end as performance
from amazon_sales
group by product_line;
