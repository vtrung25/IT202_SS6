use ss1;
alter table orders 
add column total_amount decimal(10, 2);
delete from orders;
insert into orders (order_id, customer_id, order_date, status, total_amount) values
(101, 1, '2024-01-05', 'completed', 1500.00),
(102, 2, '2024-01-10', 'pending',   2300.50),
(103, 1, '2024-02-01', 'completed',  980.00),
(104, 3, '2024-02-15', 'cancelled', 1200.00),	
(105, 4, '2024-03-01', 'pending',   1750.75);
select * from orders;

select c.customer_id, c.full_name, max(o.total_amount) as max_order_amount
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select c.customer_id, c.full_name, sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
order by total_spent desc;
