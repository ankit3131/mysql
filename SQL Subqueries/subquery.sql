select *  from  groupby

-- avergae salary
SELECT name , salary
from groupby
WHERE salary > (
SELECT avg(salary) 
from groupby
)

-- highest salary
SELECT name , salary
from groupby
WHERE salary >= (
SELECT MAX(SALARY) as highest_salary
from groupby
)

-- same department
select name , department
from groupby
WHERE department = (
select department 
from groupby
where name = "Yash Pal"
)

-- highest salary
select department , salary
from groupby
WHERE salary = (
select MAX(salary)
from groupby
)

select * from groupby

-- same department
select name , department
from groupby
where department = (
select department
from groupby
where name = "Yash Pal"
)

---IN use 
select name , department
from groupby
where department IN (
select department 
from groupby
where salary > 40000
)

-- NOT IN
SELECT distinct  department
FROM groupby
WHERE department NOT IN (
    SELECT department
    FROM groupby
    WHERE salary < 30000
);

-- avg salary
select name , department , salary
from groupby
WHERE salary > (
select AVG(salary) as avg_salary
from groupby
WHERE department = "Backend"
)


-- find second highest salary
select MAX(salary) as highest_salary
from groupby
WHERE salary < (
SELECT MAX(salary)
from groupby
)

select * from groupby

-- averge highest salary 
select name , department , salary
from groupby e
where salary > (
select avg(salary)
from groupby
where department = e.department 
)

-- find highest salary
select department , SUM(salary) As total_salary
from groupby
GROUP BY department
ORDER BY total_salary DESC
limit 1


-- more then any salary
SELECT name, department, salary
FROM groupby
WHERE salary > ANY (
    SELECT salary
    FROM groupby
    WHERE department = 'Backend'
);

-- Department-wise salary report
SELECT department , AVG(salary) as avg_salary , COUNT(*) total_employees , sum(salary)
from groupby
group by department
having AVG(salary) > 30000


select * from employe


select employe.name , employe.salary , 
groupby.name
from groupby
inner join employe
on employe.id = groupby.id

-- Average salary use
select name , department , salary
from groupby
where salary > (
select avg(salary) as avg_salary
from groupby
WHERE department = groupby.department
)

-- total salary , name ,total employe , avg salary
select department , count(department) , sum(salary) as total_salary , avg(salary)
from groupby
GROUP BY department
HAVING total_salary > 70000

-- highest salary department
select name , department , salary
from groupby as g
WHERE salary = (
SELECT MAX(salary)
from groupby
)

-- second highest salary
SELECT name , department , salary
from groupby
where salary = (
SELECT MAX(salary)
from groupby
    WHERE salary < (
    SELECT MAX(salary)
    from groupby
)
)

-- minimuam salary 
SELECT department , count(name) as Total_employess , min(salary) as min_salary
from groupby
GROUP BY department
having(min_salary) > 30000

-- higest salary
SELECT name , department , salary
from groupby
where department = (
select department
from groupby
where salary = (
select max(salary)
from groupby
)
)

-- avergae salary
select department , avg(salary) as avg_salary , count(name)
from groupby
GROUP BY department
having(avg_salary) > (
select avg(salary)
from groupby
)