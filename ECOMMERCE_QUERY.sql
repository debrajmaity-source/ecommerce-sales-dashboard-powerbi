create database if not exists ecomerce;
use ecomerce;
select * from orders;
-- total orders
select count(*) as total_orders from orders;
-- total sales
select sum(Net_Amount) as Total_sales from orders;
-- top product
select Product,sum(Net_Amount) as sales
from orders 
group by product
order by sales desc;
-- top cities
select city,sum(Net_Amount) as sales
from orders group by city
order by sales desc;
-- monthly sales
select month,sum(Net_Amount) as sales
from orders 
group by month 
order by sales desc;
-- highest profit products 
select Product,
sum(profit) as profit
from orders
group by product
order by profit desc;
-- payment mode distribution
select Payment_Mode ,
count(*) as total_orders from orders
group by Payment_Mode;
-- cancelled orders
select * from orders
where Order_Status = 'cancelled';
--- password reset
ALTER USER 'root'@'localhost' IDENTIFIED BY '123456';
FLUSH PRIVILEGES;


