use ss1;
create table customers (
    customer_id int primary key,
    full_name varchar(255),
    city varchar(255)
);

create table orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    status enum('pending', 'completed', 'cancelled'),
    foreign key (customer_id) references customers(customer_id)
);
insert into customers (customer_id, full_name, city) values
(1, 'Nguyen Van An', 'Ha Noi'),
(2, 'Tran Thi Binh', 'Hai Phong'),
(3, 'Le Minh Chau', 'Da Nang'),
(4, 'Pham Hoang Duc', 'Ho Chi Minh'),
(5, 'Vo Thi Mai', 'Can Tho');
insert into orders (order_id, customer_id, order_date, status) values
(101, 1, '2024-01-05', 'completed'),
(102, 2, '2024-01-10', 'pending'),
(103, 1, '2024-02-01', 'completed'),
(104, 3, '2024-02-15', 'cancelled'),
(105, 4, '2024-03-01', 'pending');

select o.*, c.full_name
from orders o
join customers c on o.customer_id = c.customer_id;

select c.customer_id, c.full_name, count(o.order_id) as total_orders
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select c.customer_id, c.full_name, count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;