-- Temporary Table

use parks_and_recreation;

create temporary table temp_table(
first_name varchar(20),
last_name varchar(20),
favorite_movie varchar(100)
);

select * from temp_table;

insert into temp_table
values('venky','AD','game of thrones');

select * from employee_salary;

create temporary table salary_over_50k(
select * from employee_salary where salary >50000
);

select * from salary_over_50k;

-- Stored procedures

select * 
from employee_salary
where salary >=50000;

create procedure large_salaries()
select * 
from employee_salary
where salary >=50000;

call large_salaries();

delimiter $$
create procedure large_salaries1()
begin
     select *
     from employee_salary
     where salary >= 50000;
	 select *
     from employee_salary
     where salary >= 10000;
end $$
delimiter ;

call large_salaries1();

select * from employee_salary;


-- Stored procedures(useing parameter)


delimiter $$
create procedure large_salaries4(sample int)
begin
     select salary from employee_salary
     where employee_id = sample;
end $$
delimiter ;

call large_salaries4(1);


-- Triggres and Events

delimiter $$
create trigger employee_insert
       after insert on employee_salary
       for each row
Begin 
    insert into employee_demographics (employee_id,first_name,last_name)
    values(new.employee_id,new.first_name,new.last_name);
end $$
delimiter ;

select * from employee_salary;

insert into employee_salary(employee_id, first_name,last_name,occupation,salary,dept_id)
values(13,"Venky","AD","data Analysis",100000,2);

select * from employee_demographics;

-- Events

delimiter $$
create Event delect_retirees
ON Schedule every 30 Second
DO
begin
     delete 
     from employee_demographics
     where age >= 61;
end $$
delimiter ;

select * from employee_demographics;
