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

-- between salary
select name , salary ,
case
when salary >= 55000 then "high salary"
when salary between 35000 and 50000 then "Average Salary"
else "low salary"
end as salary_status
from groupby

select * from groupby
-- high salary

select name , salary,
case
when salary >= 59400 then "High"
when salary >= 50000 then "Medium"
when salary >= 44000 then "Low"
else "Very Low"
End as salary_catgeory 
from groupby
order by salary_catgeory desc

SELECT name , salary,
CASE
WHEN salary>=45000 then 'Senior'
WHEN salary>=35000 then 'Mid-Level'
WHEN salary>=30000 then 'Junior'
else 'Fresher'
END as employee_category
from groupby

-- case + group by
select department,
case
WHEN salary >= 45000 then 'High'
WHEN salary >= 35000 then 'Medium'
else "Low"
END as 'salary_category',
count(*) as total_employees	
from groupby
GROUP BY 
department,
case
WHEN salary >= 45000 then 'High'
WHEN salary >= 35000 then 'Medium'
else "Low"
END;


--  case and sum
select department ,
case 
when salary >= 40000 then "High salary"
else "Normal salary"
end as 'Salary_catgery' ,
SUM(salary) as total_salary
from groupby
group by department,
case
when salary >= 40000 then 'High salary'
else 'Normal salary'
END;


-- case + max
select department , 
case 
when salary >= 40000 then 'High salary'
else 'Normal Salary'
END AS 'salary_catgery' , 
max(salary) as maximum_salary
from groupby
GROUP BY department ,
case 
when salary >= 40000 then 'High salary'
else 'Normal Salary'
end;

-- case + min
select department ,
case 
when salary >= 40000 then 'High Salary'
else 'Normal Salary'
end as 'salary_category' ,
min(salary) as minimum_salary 
from groupby
GROUP BY department ,
case 
when salary >= 40000 then 'High Salary'
else 'Normal Salary'
end;

-- case + having
select department ,
case 
when salary >= 40000 then 'High Salary'
else 'Normal Salary'
END AS salary_category , 
count(*) as total_employees
from groupby
where salary >= 40000
GROUP BY department 
HAVING count(*) >= 1
