# Write your MySQL query statement below
select e.name As employee from employee e
join employee m on e.managerId = m.Id
where e.salary > m.salary;