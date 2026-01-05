use ss1;
select order_date,
count(order_id) as total_orders,
sum(total_amount) as total_revenue
from orders
group by order_date
having sum(total_amount) > 10000000;
