use parks_and_recreation;

show tables;
SELECT * FROM employee_demographics;
SELECT * FROM employee_salary;
SELECT * FROM parks_departments; 

select gender,avg(age) ,max(age),sum(age),min(age),count(age) 
from employee_demographics
group by gender;

select gender,avg(age) 
from employee_demographics where gender = "Male"
group by gender;

select gender,count(*)
from employee_demographics where gender = "Male"
group by gender ;

-- order by
SELECT * 
FROM employee_demographics
order by first_NAME DESC;

 SELECT * 
FROM employee_demographics
order by age desc, employee_id asc;

SELECT gender,avg(age)
FROM employee_demographics
where gender = "Female"
group by gender
having avg(age)>10;

-- limit and aliasing

select * from employee_demographics
limit 3,1;

select * from employee_salary;

select occupation, sum(Salary) as A from employee_salary
group by occupation order by A desc limit 5,1;
   

-- Union

select first_name ,last_name from employee_salary
union 
select first_name ,last_name from employee_demographics;

select first_name ,last_name ,"Old man" as label
from employee_demographics
where age >40 and gender = "male"
union 
select first_name ,last_name ,"Old women" as label
from employee_demographics
where age >40 and gender = "Female"
union
select first_name ,last_name ,"Highly_paying Salary" as label
from employee_salary
where salary > 70000
order by first_name,last_name;


-- string Function

select first_name ,
left(first_name,4),
right(first_name,4),
substring(first_name,3,2),
birth_date,
substring(birth_date,6,2),
Ltrim(first_name),
trim(first_name),
rtrim(first_name)
from employee_demographics;


select locate('X','Alexander');

select first_name ,locate('an',first_name)
from employee_demographics;

select first_name,
last_name,
concat(first_name,last_name) as Without_space_Full_name,
concat(first_name, ' ',last_name) as Full_name
from employee_demographics;

-- case Statemants

select first_name ,last_name , Age,
case 
when age >30 then "Young"
when age between 31 and 50 then "Old"
else "on Death's Door" 
end as age_info
from employee_demographics;

-- sunqueries
 select * 
 from employee_demographics 
 where employee_id in (
					  select Employee_id
					  from employee_Salary where dept_id =1)
;


select first_name, salary,
(select avg(salary) from employee_salary)
from employee_salary;

select * from employee_demographics;

select avg(max_age)
from (select gender,
Avg(age) as avg_age,
max(age) as max_age,
min(age) as min_age,
count(age)
from employee_demographics
group by gender) as Agg_table;

select gender,
Avg(age) as avg_age,
max(age) as max_age,
min(age) as min_age,
sum(age) as sum_age,
count(age)
from employee_demographics
group by gender;

select * from employee_salary;

select * from employee_demographics;

select gender, avg(salary)
from  employee_demographics e
join employee_salary s
on e.employee_id = s.employee_id
group by gender;

-- Window Funcation

select e.first_name, e.last_name ,gender, avg(salary)
from  employee_demographics e
join employee_salary s
on e.employee_id = s.employee_id
group by e.first_name, e.last_name, gender ;

select e.first_name, e.last_name , gender, avg(salary) over(partition by gender)
from  employee_demographics e
join employee_salary s
on e.employee_id = s.employee_id;

select e.first_name, e.last_name , gender, salary, sum(salary) over(partition by gender order by e.employee_id) as rolling_total
from  employee_demographics e
join employee_salary s
on e.employee_id = s.employee_id;

select e.employee_id, e.first_name, e.last_name , gender, salary, row_number() over()
from  employee_demographics e
join employee_salary s
on e.employee_id = s.employee_id;

select e.employee_id, e.first_name, e.last_name , gender, salary, 
row_number() over(partition by gender order by salary desc) as Row_num,
rank() over(partition by gender order by salary desc) as Rank_num,
dense_rank() over(partition by gender order by salary desc) as dense_Rank_num  
from  employee_demographics e
join employee_salary s
on e.employee_id = s.employee_id;


-- CTEs

with CTE_example as 
(
select gender, Avg(salary) avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) count_sal
from employee_demographics dem
join employee_salary sal
on dem.employee_id = sal.employee_id
group by gender
)
select avg(avg_sal) from CTE_example;


with CTE_example as 
(
select employee_id, gender, birth_date
from employee_demographics
where birth_date > '1985-01-01'
),
CTE_example2 as 
(
select employee_id, salary
from employee_salary
where  salary>50000
)

select * 
from CTE_example E1 
join
CTE_example2 E2
on E1.employee_id = E2.employee_id
;
