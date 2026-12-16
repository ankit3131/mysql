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


-- based salary
select name , salary ,
case 
when salary >= 59000 then "Senior" 
when salary >= 50000 then  "Mid-Level" 
when salary >= 44000 then "Juinor" 
else "Trainee"
end as employe_level
from groupby
order by employe_level asc

select * from groupby

-- department 
select name , department,
case
when department = "IT" then "Technical Team"
when department = "Backend" then "Backend"
when department = "FULLBackend" then "FULLBackend"
else "Other Department"
end as team_category
from groupby;