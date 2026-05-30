create schema netology;
create table netology.films(
title text not null,
length smallint not null,
release_year smallint not null,
rating smallint
);

insert into netology.films (title, length, release_year, rating)
values 
 ('Чебурашка', 130, 2023, 9),
 ('Бэтмен', 120, 2023, 8),
 ('Супермен', 130, 2024, 8);

select avg(length) from netology.films;

select title, length from netology.films
where length >= (
select avg(length) from netology.films
);

select count  (length) from netology.films;

select rating, count (*), avg(length) from netology.films  
group by rating;

select rating from netology.films
where release_year = 2024;

select rating, count (*), avg(length) from netology.films  
where rating = 9
group by rating;

select rating, count (*), avg(length) from netology.films  
group by rating
having count(*)>1;

