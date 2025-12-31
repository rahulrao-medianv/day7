select * from engineer;

select * from engineer 
where department_id=102;

select * from engineer 
where martialstatus=false;

insert into engineer
values('vara','vara@gmail.com',106,'9963459921',8000,TRUE);

insert into engineer
values('sada','sada@gmail.com',107,'8863459921',9000,TRUE);

select max(salary) as max_salary from engineer;


select * from engineer 
where salary=70000;

select * from engineer 
where salary<70000;

select * from engineer 
where salary<70000 and martialstatus=TRUE;

insert into engineer
values('eshwar','eshwar@gmail.com',109,null,10000,TRUE);

select * from engineer
where email is null;

select * from engineer
where phone is null;