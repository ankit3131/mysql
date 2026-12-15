-- case:- case condtion use when will be use if else condtion use

-- case salary use
select name , salary,
CASE
when salary >= 40000 THEN "HIGH SALARY"
ELSE "LOW SALARY"
END AS salary_status
FROM groupby

-- case with Group by
select 
case 
when salary >= 55000 then "High"
when salary >= 50000 then "Medium"
else "Low salary"
END AS salary_status,
count(*) as total_count
from groupby
GROUP BY salary_status

select * from groupby

-- catgery ervery employe
select name , salary,
case
when salary >= 55000 then "High"
when salary >= 50000 then "Mediuam"
else "Low"
end as salary_category
from groupby