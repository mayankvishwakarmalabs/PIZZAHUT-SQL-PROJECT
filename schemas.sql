create database pizzahut;
select * from pizzas;
select count(*) from pizzas;
create table orders 
(ordersorder_id int not null,
order_date date not null,
order_time time not null,
primary key(order_id) 
);


create table orders_details-- 
(order_details_id int not null,
order_id int not null,
pizza_id text not null,
quantity int not null,
primary key(order_details_id) 
);
