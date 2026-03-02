create table Dept(deptno int primary key,
				  DName varchar(100) not null,
                  Loc varchar(100) not null
                  );
 insert into dept values
 (10,'OPERATIONS','BOSTON'),
 (20,'RESEARCH', 'DALLAS'),
 (30,'SALES','CHICAGO'),
 (40,'ACCOUNTING','NEW YORK');
 CREATE TABLE Employee (
    Empno INT PRIMARY KEY NOT NULL unique, 
    Ename VARCHAR(50),
    Job VARCHAR(50) DEFAULT 'CLERK', 
    Mgr INT,
    Hiredate DATE,
    Sal DECIMAL(10, 2) CHECK (Sal > 0), 
    Comm DECIMAL(10, 2),
    Deptno INT,
    CONSTRAINT fk_dept FOREIGN KEY (Deptno) REFERENCES Dept(Deptno) 
);
insert into employee values
(7369,'SMITH','CLERK',7902,'1890-12-17',800,NULL,20),
(7499,'ALLEN','SALESMAN',7698,'1981-02-20',1600, 300, 30),
(7521,'WARD','SALESMAN',7698,'1981-02-22',1250,500, 30),
(7566,'JONES','MANAGER',7839,'1981-04-02',2975, NULL , 20),
(7654,'MARTIN','SALESMAN',7698,'1981-09-28',1250,1400,30),
(7698,'BLAKE','MANAGER',7839,'1981-05-01',2850,null,30),
(7782,'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10),
(7788,'SCOTT','ANALYST',7566,'1987-04-19',3000,NULL,20),
(7839,'KING','PRESIDENT',NULL ,'1981-11-17',5000,NULL,10),
(7844,'TURNER','SALESMAN',7698,'1981-09-08',1500,0,30),
(7876, 'ADAMS','CLERK',7788,'1987-05-23',1100,NULL,20),
(7900,'JAMES','CLERK',7698,'1981-12-03',950,NULL ,30),
(7902,'FORD','ANALYST',7566,'1981-12-03',3000,NULL ,20),
(7934, 'MILLER','CLERK',7782,'1982-01-23',1300,NULL ,10);

SELECT * FROM EMPLOYEE;
/*Q3-List the Names and salary of the employee whose salary is greater than 1000*/
select ename,sal
from employee
where sal> 1000;
/*Q4 - List the details of the employees who have joined before end of September 81.*/
select *
from employee
where hiredate < '1981-09-30';
/*Q5 - List Employee Names having I as second character.*/
Select ename
from employee
where ename like '_I%';
/*Q6-List Employee Name, Salary, Allowances (40% of Sal), P.F. (10 % of Sal) and Net Salary. Also assign the alias name for the columns*/
select ename, sal as 'Salary', (sal*0.4) as 'Allowances', (sal*0.1) as 'P.F', 
(sal + (sal*0.4))- (Sal*0.1) as 'Net Salary'
from employee;
/*Q7 - List Employee Names with designations who does not report to anybody*/
select ename , Job
from employee
where mgr is null;
/*Q8 - List Empno, Ename and Salary in the ascending order of salary.*/
select empno, ename, sal as 'Salary'
from employee
order by sal asc;
/*Q9 - How many jobs are available in the Organization ?*/
select count(distinct job) as "Job Count"
from employee;
/*Q10 - Determine total payable salary of salesman category*/
Select Sum(Sal) as "Total Payable Salary"
from employee
where job = "Salesman";
/*Q11 -List average monthly salary for each job within each department   */
select deptno as "Dept_ID" ,job as 'Job Title', avg(Sal) as 'Average Salary'
from employee
group by Deptno, job
order by deptno;
/*Q12 Use the Same EMP and DEPT table used in the Case study to Display EMPNAME, SALARY and DEPTNAME in which the employee is working.*/
select ename as 'Emp_Name', sal as 'Salary', Dname as 'Dept_Name'
from employee
join dept on employee.Deptno = dept. deptno;
/*Q13 -Create JOB Grades table*/
create table Job_grades (
grade varchar(2), lowest_sal int, Highest_sal int);

insert into job_grades values
('A', 0, 999),
('B', 1000,1999),
('C',2000,2999),
('D',3000,3999),
('E',4000,5000);

SELECT * FROM job_grades;
drop table job_grades;
/*Q14 Display the last name, salary and  Corresponding Grade.*/
SELECT 
    e.ename AS "Last Name",
    e.sal AS "Salary",
    JG.grade AS "Grade"
FROM 
    employee e
JOIN 
    JOB_GRADES JG ON e.sal BETWEEN JG.lowest_sal AND JG.highest_sal
ORDER BY 
    e.sal DESC;
    
    /*Q15 Display the Emp name and the Manager name under whom the Employee works in the below format .*/
    select concat(e1.ename , ' reports to ' , m1.ename ) AS "Emp Report to Mgr"
    from employee e1 join employee m1 on 
    e1.mgr = m1.Empno;
   /*Q16- Display Empname and Total sal where Total Sal (sal + Comm) */
   select ename , 
   case
   when Comm is null then sal 
   when Comm is not null then (sal + Comm) 
   end 'Total Sal'
   from employee;
   /*Q17 - Display Empname and Sal whose empno is a odd number*/
   select ename, sal
   from employee
   where mod(empno,2)=1;
  /*Q18 Display Empname , Rank of sal in Organisation , Rank of Sal in their department*/
  select ename, Deptno, dense_rank() over ( order by Sal desc) as " Rank of Sal in Org" ,
  dense_rank() over(partition by deptno order by Sal desc) as " Rank of Sal in Dept"
  from employee;
   
  /*Q19 - Display Top 3 Empnames based on their Salary*/
   select ename,sal
   from employee
   order by sal desc
   limit 3;
   /*Q20 - Display Empname who has highest Salary in Each Department.*/
   select ename , Deptno , Sal
   from employee e1
   where sal = (select max(Sal) 
                from employee e2
                 where e1.Deptno = e2.Deptno); 