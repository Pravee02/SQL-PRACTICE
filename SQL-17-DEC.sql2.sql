-- Create department table
create table Departments(
		departmentId smallint  primary key,
		departmentName varchar(50)
		);

-- Create employment tale
create table Employees(
		empId smallint primary key,
		empName varchar(50),
		dptId smallint constraint
		fk_emp_dept_deptid foreign key(dptId) 
		references Departments(departmentId)
		)

-- Project table
create table Project(
		projectId smallint,
		projectName varchar(50)
			);

-- Alter table to create primary key
alter table project 
alter column projectId smallint not null

Alter Table project 
add constraint pk_projectId primary key(projectId)

-- adding new column to existing table
alter table project 
add  empid smallint 

alter table project
add constraint fk_emp_proj_id foreign key(empid)
references Employees(empId)

insert into Departments 
values
(1,'R&D'),
(2,'Development'),
(3,'sales & marketing')
select * from Departments;

insert into Employees
values(1,'praveen',2),
(2,'Roshan',1),
(3,'rohanth',3),
(4,'shivu',2)
select * from Employees;

insert into Project
values(1,'smart-trash', 1),
(2,'code System' ,2)
select * from Project;

alter table project
add depid smallint

alter table project
add constraint fk_dep_proj_id foreign key(depid)
references Departments(departmentId)

select * from Departments;
select * from Employees;
select * from Project;

delete from Departments
where departmentId=3

drop table Project 

alter table Employees
add depname varchar(50)

alter table Employees
add constraint fk_emp_dpt_name foreign key(depname)
references Departments(departmentName)

alter table Departments
add constraint dept_uniq unique(departmentName)

-- create a self foreign key (same table) home work

create table teachers(
		teachers_id smallint,
		teachers_name varchar(50)
		)

create clustered index index_teacherid
on teachers(teachers_id);