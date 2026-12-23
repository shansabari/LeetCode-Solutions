# Write your MySQL query statement below
with recursive levels as (
    select employee_id,
    employee_name,
    1 as level
    from Employees
    where manager_id is null

    union all

    select e.employee_id,e.employee_name,l.level + 1 as level
    from Employees e
    join levels l on e.manager_id = l.employee_id
), 
org_closure as (
    Select 
    employee_id as manager_id, 
    employee_id as report_id
    from Employees

    union all 
    
    select
    c.manager_id,
    e.employee_id as report_id
    from org_closure c
    join Employees e
    on e.manager_id = c.report_id 
),
subtree_metrics as(
    select 
    c.manager_id as employee_id,
    count(*) - 1 as team_size,
    sum(e.salary) as budget
    from org_closure c
    join Employees e
    on e.employee_id = c.report_id
    group by c.manager_id
)
select 
l.employee_id,
l.employee_name,
l.level,
m.team_size,
m.budget
from levels l 
join subtree_metrics m
on l.employee_id = m.employee_id
order by 
l.level asc, 
m.budget desc,
l.employee_name asc;