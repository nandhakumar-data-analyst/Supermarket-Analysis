select * from customers;

-- total sales by branch

select branch,round(sum(total),2) as total_sales
from customers
group by branch;

-- average rating per category

select category,round(avg(rating),2) as avg_rating
from customers
group by category;

-- top highest selling cities

select city,round(sum(total),2) as total_sales
from customers
group by city;

-- count of member vs normal customerss

select customer_type,count(*)as customer_count
from customers
group by customer_type;

-- monthly sales trend

select date_format(STR_TO_DATE(date,'%d-%m-%Y'),'%Y-%m') as month,
round(sum(total),2) as monthly_sales
from customers
where date is not null
group by month
order by month;

-- payment method usage percentage

select payment,round(count(*)* 100.0/ (select count(*)
from customers),2) as usage_percentage
from customers
group by payment;

-- gender wise total profit

select gender,round(sum(profit),2) as total_profit
from customers
group by gender;

-- highest profit category

select category,round(sum(profit),2) as total_profit
from customers
group by category
order by total_profit desc;

-- rank branches by profit

select branch,round(sum(profit),2) as total_profit,
rank() over (order by sum(profit) desc ) as profit_rank
from customers
group by branch;

-- customers with above average spending

select * from customers
where total > (select avg(total) from customers);

-- running total of sales by date

select date,round(sum(total),2) as daily_sales,
round(sum(sum(total)) over (order by date),2)
as running_total
from customers
group by date
order by date;