create schema mbe19_practice2;
use mbe19;

select * from categories;

select categoryid,CategoryName 
from categories ;


select * 
from orders 
where employeeid=5 and shipperid=2;

select * 
from customers
where country='germany';
SELECT CustomerName, City, Country FROM Customers;

# how to create table: 1. Name of table 2. Name of columns 3. define datatypes
use mbe19;

Create table emp
( empid int, 
 firstname varchar(50),
 lastname varchar(50),
 age int,
 gender varchar(50)
 );

select * from emp;

# insert data into TABLE-emp
insert into emp values
(1001,'Jim','Halpert',30,'Male'),
(1002,'Pam','Sharma',30 ,'Female'),
(1003,'Dwight','Schrute',29,'Male'),
(1004, 'Angela', 'Martin', 31, 'Female'),
(1005, 'Toby', 'Flenderson', 32, 'Male'),
(1006, 'Michael', 'Scott', 35, 'Male'),
(1007, 'Meredith', 'Palmer', 32, 'Female'),
(1008, 'Stanley', 'Hudson', 38, 'Male'),
(1009, 'Kevin', 'Malone', 31, 'Male');

select * from emp;

# Create "Empsalary" , columns- empid int, jobtitle varchar(), salary int
create table empsalary
( empid int,
jobtitle varchar(50),
salary int);

select* from empsalary;

insert into empsalary values
(1001, 'Salesman', 45000),
(1002, 'Receptionist', 36000),
(1003, 'Salesman', 63000),
(1004, 'Accountant', 47000),
(1005, 'HR', 50000),
(1006, 'Regional Manager', 65000),
(1007, 'Supplier Relations', 41000),
(1008, 'Salesman', 48000),
(1009, 'Accountant', 42000);

Insert into emp values
(1011,'Ryan','Howard',26, 'Male'),
(NULL, 'Holly','Flax',NULL,NULL),
(1013,'Darryl','Philbin',Null,'Male');

select * from emp;
SELECT * FROM EMP;
SelecT * FroM EmP;

/*
1. Joins
2. Union
3. Case statement
4. Having Clause
5. Update/delete
6. Partition by
7. String Function
8. Stored Procedure
9. Views
10. Subqueries
*/
# JOINS-FULL,INNER, RIGHT,LEFT
select * from emp;
select * from empsalary;

# INNER JOIN
select *
from emp # Table A
inner join empsalary # Table B
on emp.empid=empsalary.empid;

select *
from emp
inner join empsalary
on emp.empid=empsalary.empid;


select *
from empsalary
inner join emp
on empsalary.empid=emp.empid;

select *
from empsalary
join emp
on empsalary.empid=emp.empid;

# Union
select * from emp
UNION
select * from empsalary;

Create table empit
( empid int, 
 firstname varchar(50),
 lastname varchar(50),
 age int,
 gender varchar(50)
 );
 
 insert into empit values
(1020,'Jim','Halpert',30,'Male'),
(1021,'Pam','Sharma',30 ,'Female'),
(1022,'Dwight','Schrute',29,'Male')
;

select * from emp
union
select * from empit;

 insert into empit values
(1001,'Jim','Halpert',30,'Male'),
(1002,'Pam','Sharma',30 ,'Female'),
(1003,'Dwight','Schrute',29,'Male')
;

select * from emp
union all
select * from empit;

select empid,firstname,age from emp
UNION
select empid,jobtitle,salary from empsalary;

# Case statement
select firstname,lastname,age,
 case
	when age>30 then 'Experienced'
    when age between 27 and 30 then 'Young emp'
    else 'Freshers'
end
from emp;

select firstname,lastname,jobtitle,salary,
case
	when jobtitle= 'Salesman' then salary+(salary*0.10)
    when jobtitle= 'Accountant' then salary+(salary*0.05)
    when jobtitle = 'HR' then salary+(salary*0.001)
    else salary+(salary*0.03)
end as salaryAfterRaise
from emp
join empsalary
on emp.empid=empsalary.empid;


# Having clause-SUM, AVG, MIN, MAX,COUNT
select JOBTITLE,AVG(salary)
from empsalary
where jobtitle='salesman'
group by jobtitle;

select JOBTITLE,AVG(salary)
from empsalary
group by jobtitle
having avg(salary)>45000 # having use for calculated columns only
order by avg(salary) desc # order by is use for sorting data
limit 2; # limit is use for geting TOP values

select orderid,sum(Quantity)
from orderdetails
group by orderid;

# 5. Update/delete

select * from emp;
update emp
set empid=1012
where firstname='holly' and lastname='Flax';

update emp
set age=31 ,gender='Female'
where firstname='holly' and lastname='Flax';

update emp
set age=30
where gender='Male';

# DELETE
delete from emp
where empid=1002;

update emp
set empid= NULL
where firstname='holly' and lastname='Flax';


# 6. Partition by

select firstname,lastname,jobtitle,salary,
	count(jobtitle) over (partition by jobtitle) as Total_gender
from emp
join empsalary
on emp.empid=empsalary.empid;

select *,
 count(SupplierID) over (partition by SupplierID) as Total_orders 
from products;


# 7. String Function
create table emperror
( empid varchar(50),
 firstname varchar(50),
 lastname varchar(50)
 );

insert into emperror values
('1001 ','Jim','Halpert'),
('   1002 ','Pam','Sharma'),
('  1003   ','DWight','Schrute- Fired');

select * from emperror;
# Using TRIM, LTRIM,RTRIM

select empid, trim(empid) as modifiedID
from emperror;

# REPLACE
select lastname, replace(lastname,'- Fired','') as modified_lastname
from emperror;

/*

9. Views
*/
# 10. Subqueries
# subqueries in SELECT
select empid,salary, 
   (select avg(salary) from empsalary) as avgsalary
from empsalary;

# subqueries in FROM
select firstname,jobtitle,Total_gender
from (select firstname,lastname,jobtitle,salary,
	 count(jobtitle) over (partition by jobtitle) as Total_gender
	 from emp
	 join empsalary
	 on emp.empid=empsalary.empid) as newtable;

# subqueries in WHERE
select * 
from empsalary
 join emp
 on empsalary.empid=emp.empid
 where age>30;

create view emp_30 as 
select *
from empsalary
where empid in(
	select empid
    from emp
    where age>30);

select * from emp_30;

select * from emp;
select * from empsalary;

# 8. Stored Procedure
# get all customers from a specific city

DELIMITER //
create procedure custcity( in cityname varchar(50))
begin
	select* from customers
    where city=cityname;
end;
//
delimiter ;
call custcity('London'); 

DELIMITER //

create procedure custlocation( in location varchar(50))
begin
	select* from customers
    where Postalcode=location;
end;

//
delimiter ;

call custlocation('44000');
select * from customers;

# get Top N customers with the highest purchase amount

DELIMITER //
CREATE procedure gettopcust(in n int)
begin

select c.CustomerName, sum(Price)
from customers as c
join orders as o on c.CustomerID=o.CustomerID
join orderdetails as od on o.orderID = od.orderid
join products as p on od.ProductID=p.ProductID
group by c.CustomerName
order by sum(price) desc
limit n;

end;
//
DELIMITER ;

call gettopcust(3);












