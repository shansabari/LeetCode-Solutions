# Write your MySQL query statement below
select ip, count(*) as invalid_count from logs 
where  
length(ip) - length(replace(ip,'.',''))!= 3
or substring_index(ip, '.',1) not regexp '^(0|[1-9][0-9]{0,2})$'
or substring_index(substring_index(ip, '.',2), '.', -1) not regexp '^(0|[1-9][0-9]{0,2})$'
or substring_index(substring_index(ip, '.',3),'.',-1) not regexp '^(0|[1-9][0-9]{0,2})$'
or substring_index(ip,'.',-1) not regexp '^(0|[1-9][0-9]{0,2})$'
or cast(substring_index(ip,'.',1) as unsigned) > 255
or cast(substring_index(substring_index(ip,'.',2),'.',-1) as unsigned) > 255
or cast(substring_index(substring_index(ip,'.',3),'.',-1) as unsigned) > 255
or cast(substring_index(ip,'.',-1) as unsigned) > 255
group by ip
order by invalid_count desc, ip desc; 