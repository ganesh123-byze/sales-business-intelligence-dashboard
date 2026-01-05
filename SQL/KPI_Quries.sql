create database sales_bi;
use sales_bi;

CREATE TABLE sales_data (
    order_id VARCHAR(20),
    order_date DATE,
    customer_name VARCHAR(50),
    region VARCHAR(20),
    product_category VARCHAR(30),
    quantity INT,
    unit_price INT,
    sales INT,
    profit DECIMAL(10,2),
    payment_mode VARCHAR(20)
);

select count(*) from sales_data;
select * from sales_data limit 10;

-- Total profit and Total sales
select
   sum(sales) as Total_sales,
   sum(profit) as Total_profit
from sales_data;   

-- Sales By Region
select region,
 sum(sales) as region_sales,
 sum(profit) as region_profit
from sales_data
group by region
order by region_sales desc;

-- Top 5 product Categories by sales
select 
    product_category,
    sum(sales) as total_sales
from sales_data    
group by product_category
order by total_sales desc
limit 5;
   
-- Monthly sales by trend
select
  Date_format(order_date,"%Y-%m") as month,  
  sum(sales) as month_sales
from sales_data
group by month
order by month;
  
-- Profit margin analysis
select
  product_category,
  round((sum(profit) / sum(sales)) * 100,2) as profit_margin
from sales_data
group by product_category  ;

-- payment mode analysis
select 
 payment_mode,
 count(*) as total_order,
 sum(sales) as total_sales
from sales_data
group by payment_mode
order by total_sales desc; 

-- high value orders
select * 
from sales_data
where sales > (
   select avg(sales)
   from sales_data
   )
order by sales desc;
 