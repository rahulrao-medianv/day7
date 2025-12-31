-- Inner join

select * from department 
join engineer 
on department.department_id=engineer.department_id;

-- natural join

select * from engineer 
natural join department;

-- right join

select * from engineer 
right join department
on engineer.department_id=department.department_id;

-- sql query for finding the employee from DEV department and having salary greater than 8k

select * from engineer 
join department 
on engineer.department_id=department.department_id 
where department.department_name='DEV' and engineer.salary>8000;

-- sql query for fetching the data of highest salary from each department left join

select distinct department.department_name,  max(engineer.salary) as highest_salary from department 
left join engineer 
on department.department_id=engineer.department_id
group by department.department_name;

-- indexes helps us to fetch the data from the database in a faster way 
-- using quick lookup mechanism 

-- syntax for creating a index

create index index_name on table_name (column1,column2);

-- syntax for deleting a index

drop index index_name on table_name;


