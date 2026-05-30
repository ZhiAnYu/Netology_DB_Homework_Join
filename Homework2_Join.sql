create schema netology_homework;
create table netology_homework.customers (
id bigserial primary key,
name varchar (50) not null ,
surname varchar (50) not null ,
age int check (age>=10 and age<=100),
phone_number varchar (20)
);

create table netology_homework.orders (
id bigserial primary key,
date date not null,
customer_id bigint not null ,
product_name varchar (100) not null,
amount int not null,
constraint fk_orders_customer
  foreign key (customer_id)
  references netology_homework.customers (id)
);

select o.product_name 
from netology_homework.orders o
join netology_homework.customers c on o.customer_id=c.id
where c.name ilike 'alexey'; 