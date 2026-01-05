use ss1;
create table products (
    product_id int primary key,
    product_name varchar(255),
    price decimal(10,2)
);
create table order_items (
    order_id int,
    product_id int,
    quantity int,
    primary key (order_id, product_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);
insert into products (product_id, product_name, price) values
(1, 'laptop', 15000000.00),
(2, 'chuot', 300000.00),
(3, 'ban phim', 700000.00),
(4, 'man hinh', 4000000.00),
(5, 'tai nghe', 1200000.00);
insert into order_items (order_id, product_id, quantity) values
(101, 1, 1),
(101, 2, 2),
(102, 3, 1),
(103, 4, 1),
(104, 5, 3);

select
    p.product_id,
    p.product_name,
    sum(oi.quantity) as total_quantity_sold,
    sum(p.price * oi.quantity) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having sum(p.price * oi.quantity) > 5000000;
