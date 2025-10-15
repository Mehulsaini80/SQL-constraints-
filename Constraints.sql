-- constraint are rules and regulation which do not allows invalid data entry in the table . 
-- not null 
create database new;
use new;
create table Test(id int); 
insert into Test values (10),(11),(10),(null); 
select * from test; 

-- not null 
create table Test2(id int not null); 
insert into Test2 values (10),(11),(10),(null); -- this will give error ! 
select * from test2;


-- unique key 
create table Test3(id int unique);  
insert into Test3 values (10),(11),(10); -- this will give error !    duplicate values 
select * from test3; 

-- default 
create table Test4(id int,gender varchar(20) default 'male');  
insert into Test4(id) values (10);  
select * from test4; 


-- check 
create table Test5(id int check (id>5),gender varchar(20));  
insert into Test5(id) values (10);  
insert into Test5(id) values (1);   -- this will give an error 
select * from test5;  


-- check 
create table Test6(id int check (id>5),gender varchar(20) check (gender in ('male','female')));   
insert into Test6(id,gender) values (10,'male');  
insert into Test6(id,gender) values (12,'transgender');   -- this will give an error 
select * from test6;  


-- check constraint name 
create table Test7(id int check (id>5),gender varchar(20) constraint db_test8_gender_check check (gender in ('male','female')));   
insert into Test7(id,gender) values (10,'male');  
insert into Test7(id,gender) values (12,'transgender');   -- this will give an error 
select * from test7; 

-- Primary key 
create table Test8(id int PRIMARY KEY ,gender varchar(20) constraint db_test8_gender_check check (gender in ('male','female')));   
insert into Test8(id,gender) values (10,'male');  
insert into Test8(id,gender) values (10);   -- this will give an error 
select * from test8; 


create table Test9(
  id int PRIMARY KEY,
  gender varchar(20) constraint chk_gender check (gender in ('male','female'))
);

insert into Test9(id,gender) values (10,'male');   -- works
insert into Test9(id,gender) values (10,'female'); -- not works 

select * from Test9;  



create table product(pid int primary key,pname varchar(20)); 
insert into product values(101,'iphone'); 
insert into product values(102,'ipad'); 
select * from product;


-- without foreign key 
create table orders (order_id int , price int , pid int);
insert into orders values (1081,200,101),(1982,250,102),(1983,257,101),(1984,500,108) ; 
select * from orders;

-- with foreign key 
create table orders2 (order_id int , price int , pid int, foreign key (pid) references product(pid)); 
insert into orders2 values (1081,200,101),(1982,250,102),(1983,257,101),(1984,500,108) ; 
select * from orders2;


-- Q - you have to create two tables table 1 - employee - empid is primary key , emp_name , email unique , dept id foriegn key 
 -- 2 table emp_email emp_email empid pk email unique deptid foriegn key   . 
 
-- also create another table called department which has deptid  - as unique and deptname - check constraint 'biology' 'physics '
-- in the dept table and also try to insert the null value in dept id column . 

-- Ans 1 : 




create table employees(empid int primary key , emp_name varchar(30),emp_mail varchar(50) unique,dept_id int, foreign key (dept_id) references department(dept_id) );

create table department (dept_id int constraint unique_dept_id unique ,dept_name varchar(50) constraint check_dept_name check (dept_name in ('biology','physics')) ); 

insert into department values (10,'biology');  
insert into department values (null,'biology');  





