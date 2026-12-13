with nextnumbers as
(select num,
lead (num,1)over(order by id) as next_num,
lead (num,2)over (order by id)as next_next_num
from Logs 
)
select distinct num as ConsecutiveNums
from nextnumbers
where num=next_num
and num = next_next_num;