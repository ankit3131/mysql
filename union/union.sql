 --union and union all

-- union is two table same name but remove all duplicate value
-- union all keep dupliacte value

-- union
 select name from groupby
 union 
 select name from employe

 -- union all
 select name from groupby
 union all
 select name from employe


INSERT INTO employe(name , department , salary , city)
VALUES 
("ankit kumar" , "IT" , 25000 , "Noorpur")

-- duplicate remove
select name , department from groupby
union all
select name , department from employe

-- asc union order
 select name , department from groupby
 union
 select name , department from employe
 order by name asc
 
 -- department IT field
 select name  , department from groupby
 where department = "IT"
 union all
 select name , department from employe
 where department = "IT"
 
 
 -- HR exclude
 select name , department , salary from groupby
where department != "HR"
union all
select name , department , salary from employe
where department != "HR"

-- both condition use 
select name , department , salary from groupby
where department = "IT"
OR department = "Backend"
union
select name , department , salary from employe
where department = "IT"
OR department = "Backend"



-- (union all) and (not in)
select name , department , salary 
from groupby
where department not in("IT", "HR")
union all
select name , department , salary
from employe
where department not in ("IT" , "HR")

-- salary gretor then 
select name , department , salary
from groupby 
where salary > 35000
union
select name , department , salary
from employe
where salary > 35000

-- both table below salary
select name , department , salary
from groupby
where salary > 30000
union
select name , department , salary
from employe
where salary > 30000
ORDER BY salary DESC

-- where 30000 between 45000
select name , department , salary
from groupby
where salary between 30000 and 45000
union 
select name , department , salary
from employe
where salary between 30000 and 45000
ORDER BY name asc
