create database projectw1 ;
use  projectw1 ;
create table employee (EMPNO int primary key ,
ENAME varchar(30),
JOB varchar(30),
MGR int ,
HIREDATE date,
SAL int ,
COM INT,
DEPTNO int );
insert into employee values
(7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20),
(7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30),
(7521, 'WARD', 'SALESMAN', 7698, '1981-02-22', 1250, 500, 30),
(7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20),
(7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30),
(7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30),
(7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10),
(7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20),
(7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, 10),
(7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30),
(7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20),
(7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30),
(7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20),
(7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);
create table DEPARTMENT (DEPTNO int primary key ,
DNAME varchar(30),
LOCd varchar(30));
insert into DEPARTMENT values 
(10, 'ACCOUNTING', 'NEW YORK'),
(20, 'RESEARCH', 'DALLAS'),
(30, 'SALES', 'CHICAGO'),
(40, 'OPERATIONS', 'BOSTON');
 
 create table GRADE(grade int primary key,
 losal int,
 hisal int);
INSERT INTO GRADE (GRADE, LOSAL, HISAL)
VALUES
(1, 700, 1200),
(2, 1201, 1400),
(3, 1401, 2000),
(4, 2001, 3000),
(5, 3001, 9999);
select * from employee ;
select EMPNO,ENAME,SAL from employee;
select distinct JOB from employee;
select ENAME,SAL*12  annual_salary from employee;
select * from employee where  DEPTNO =10;
select ENAME from employee where JOB ='CLERK';
select ENAME from employee where ENAME like "S%";
select ENAME from employee where ENAME like "_L%";
select ENAME from employee where ENAME like "%AR%";
select ENAME from employee where year(HIREDATE) =1981;
select ENAME ,SAL from employee where SAL > 2500;
select * from employee where JOB <> "MANAGER" ;	
select * from employee where COM IS NOT NULL ;
select * from employee where MGR IS  NULL;
select * from employee where DEPTNO =30 AND JOB ='SALESMAN';
select ENAME from employee where job in ('CLERK' ,'ANALYST');
select ENAME from employee where SAL between 1000 and 2000 ;

select * from employee  order by ENAME ; 
select * from employee  order by DEPTNO ,SAL desc;
select count(*) total_employes from employee;
select sum(SAL) total_salary from employee;
select avg(SAL) avg_salary from employee; 
select max(SAL) maximum_salary,min(SAL) minimum_salary from employee;
select DEPTNO, COUNT(*) from employee group by DEPTNO;
select job , avg(SAL) avg_salary from employee group by job;
select DEPTNO,sum(SAL) total_salary from employee group by DEPTNO;
select DEPTNO from employee group by DEPTNO having count(*)>3;
select job from employee group by job  having avg(SAL)>2000 ;


select d.DNAME,s.ENAME FROM employee s inner join DEPARTMENT d on  d.DEPTNO=s.DEPTNO ;
select d.DNAME,s.ENAME,d.LOCd FROM employee s inner join DEPARTMENT d on  d.DEPTNO=s.DEPTNO ;
select E.ENAME employe , m.ENAME manger from employee E left join employee m on E.MGR=m.MGR;
SELECT E.ENAME, E.SAL, G.GRADE FROM EMPLOYEE E join GRADE G on E.SAL BETWEEN G.LOSAL AND G.HISAL;
select s.ENAME FROM employee s inner join DEPARTMENT d on  d.DEPTNO=s.DEPTNO where d.LOCd = 'NEW YORK' ;
sELECT D.DNAME FROM EMPLOYEE E JOIN DEPARTMENT D ON E.DEPTNO = D.DEPTNO WHERE E.ENAME = 'SMITH';
select ENAME FROM EMPLOYEE where SAL >(select SAL from 	EMPLOYEE where ENAME ='ALLEN');
select ENAME FROM EMPLOYEE where DEPTNO =(select DEPTNO from EMPLOYEE where ENAME ='SCOTT');
select ENAME FROM EMPLOYEE where job =(select job from EMPLOYEE where ENAME ='JONES');
select MGR from employee group by MGR having count(*)>2;
select lower(ENAME) from employee ;
select substring(ENAME,1,3) from employee ;
select ENAME,length(ENAME) from employee ;
select round(SAL,-3)from employee ;
select mod(SAL,1000)from employee ;
select current_timestamp();
select year(hiredate),ENAME from employee;
sELECT ENAME, 2025 - YEAR(HIREDATE) AS YEARS_WORKED FROM EMPLOYEE ;
CREATE TABLE DEPARTMENT1 (
DEPTNO INT PRIMARY KEY,
DNAME VARCHAR(30),
LOC VARCHAR(30)
);
ALTER TABLE DEPARTMENT add column PINCODE INT;
insert into DEPARTMENT1 VALUES (50, 'HR', 'HOUSTON');
update DEPARTMENT SET LOCd = 'ATLANTA' where DNAME = 'sales';
