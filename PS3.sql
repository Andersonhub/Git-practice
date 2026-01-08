create database ps3;

create table Employee_rewards(
Employee_ID int primary key,
Employee_Name varchar(100),
Department varchar(50),
Reward_Type varchar(50) check (Reward_Type in ('Badge', 'Coin')),
Reward_Points int,
Reward_Date date
);

insert into employee_rewards (Employee_ID, Employee_Name, Department, Reward_Type, Reward_Points, Reward_Date) values
(1,  'Alice Johnson',   '  Engineering', 'Badge',  500, '2024-01-15'),
(2,  'Bob Smith',       'Engineering',   'Coin',   800, '2024-02-10'),
(3,  'Charlie Davis',   'Sales',         'Badge',  700, '2024-03-05'),
(4,  'Diana Prince',    '  Sales',       'Coin',   450, '2024-04-01'),
(5,  'Edward King',     'HR',            'Badge',  300, '2024-01-20'),
(6,  'Fiona Lee',       'Marketing',     'Coin',   650, '2024-02-18'),
(7,  'George Miller',   '  Engineering', 'Badge',  400, '2024-03-22'),
(8,  'Hannah Scott',    'Sales',         'Coin',   900, '2024-04-15'),
(9,  'Ian Wright',      'HR',            'Badge',  250, '2024-05-02'),
(10, 'Julia Brown',     'Engineering',   'Coin',   950, '2024-05-20');

 
/*1. Aggregate Functions:				
Write a query to calculate the total reward points, the highest reward points, and the average reward points earned by all employees. */

select sum(Reward_Points) as total_points, max(Reward_Points) as highest_reward_points,
round(avg(Reward_Points)::numeric,2) from employee_rewards;

/* ROUND(CAST(AVG(Reward_Points) AS numeric), 2) */

/*2Convert all EmployeeName values to uppercase.
Remove any leading spaces from Department values.
Concatenate the EmployeeName with their Department (format: Name - Department).*/			

select upper(Employee_Name) as upper_case, 
trim(Department) as space_removed,
Employee_Name ||' - '||Department as concatenate 
from employee_rewards;

/*3. Order By and Limit:				
Write a query to fetch the top 5 employees with the highest reward points, 
sorted in descending order.*/				

select * from employee_rewards
order by Reward_Points desc
limit 5;

/*4. Group By Clause:				
Write a query to group the total reward points by department and display the department 
name along with the total points.*/				

select Department, sum(Reward_Points) as total
from employee_rewards
group by 1;

/*5. Having Clause:				
Modify the query from the previous task to only display departments that have earned more than 1000 total reward points.*/			

select Department, sum(Reward_Points) as total
from employee_rewards
group by 1
having sum(Reward_Points) > 1000;

				