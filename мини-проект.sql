SELECT count(distinct user_id) FROM users
where date between  '2023-11-07' and '2023-11-15';

select user_id,sum(view_adverts) from users 
group by user_id
order by sum(view_adverts) desc
limit 1;

select date,avg(view_adverts),count(distinct user_id) as id from users
group by date
having id > 500
order by id desc
limit 1;

select user_id, COUNT(DISTINCT(date)) as LT from users
group by user_id
order by LT desc;

select user_id,avg(view_adverts),COUNT(DISTINCT date) as LT 
from users
group by user_id
having LT >= 5
order by avg(view_adverts) desc
limit 1;

#Задание 2
create database mini_project;
create table T_tab1(
ID int unique,
Goods_type varchar(50),
Quantity int, 
Amount int,
Seller_name varchar (50)
);
insert into T_tab1(ID,Goods_type,Quantity,Amount,Seller_name) values
(1,'mobile_phone',2,400000,'MIKE'),
(2,'keyboard',1,10000,'MIKE'),
(3,'mobile_phone',1,50000,'JANE'),
(4,'monitor',1,110000,'JOE'),
(5,'monitor',2,80000,'JANE'),
(6,'mobile_phone',1,130000,'JOE'),
(7,'mobile_phone',1,60000,'ANNA'),
(8,'printer',1,90000,'ANNA'),
(9,'keyboard',2,10000,'ANNA'),
(10,'printer',1,80000,'MIKE');

create table T_tab2(
ID int unique,
Name varchar(20),
salary int, 
age int
);
insert into T_tab2(ID,Name,salary,age) values
(1,'ANNA',110000,27),
(2,'JANE',80000,25),
(3,'MIKE',120000,25),
(4,'JOE',70000,24),
(5,'RITA',120000,29);

select count(distinct Goods_type) from t_tab1;

select count(*),sum(amount) from t_tab1
where Goods_type like 'mobile_phone';

select count(*) from t_tab2
where salary > 100000;

select max(salary),min(salary),max(age),min(age)
from t_tab2;

select Goods_type,avg(Quantity) from t_tab1 
where Goods_type IN ("printer","keyboard")
group by Goods_type;

select Seller_name,sum(amount) from t_tab1
group by Seller_name;

select g.Seller_name,g.Goods_type,g.Quantity,g.amount,s.salary,s.age 
from t_tab1 g
join t_tab2 s
on g.ID = s.ID;

select s.Name,s.age
from t_tab2 s
left join t_tab1 g
on g.Seller_name = s.Name
where g.ID is null;

select g.Seller_name,s.salary
from t_tab1 g
join t_tab2 s
on g.ID = s.ID
where s.age <26;

SELECT count(*) 
FROM t_tab1 t
JOIN t_tab2 t2 ON t2.name = t.seller_name
WHERE t2.name = 'RITA';







