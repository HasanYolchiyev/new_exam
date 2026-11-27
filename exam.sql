-- select * from hr.EMPLOYEES
-- Where LOCATION_ID IN (Select loc.city, Max(emp.salary)
-- from hr.EMPLOYEES
-- inner Join hr.DEPARTMENTS dep
-- ON emp.DEPARTMENTS_ID=dep.DEPARTMENT_ID
-- Inner JOIN hr.LOCATIONS loc 
-- ON dep.LOCATION_ID=loc.loc.LOCATION_ID
-- Group by loc.City;)


Select * from hr.EMPLOYEES
where DEPARTMENT_ID in (
    select DEPARTMENT_ID from hr.EMPLOYEES
    group by DEPARTMENT_ID
    HAving Avg(salary)=(
    SELECT Max(Avg(salary)) from hr.EMPLOYEES
    Group BY DEPARTMENT_ID
)
)

-- 1
Select EMPLOYEE_ID,FIRST_NAME||' '||LAST_NAME,HIRE_DATE,
CASE
    When TO_CHAR(HIRE_DATE,'MM') IN ('12','01','02') Then 'QIŞ'
    When TO_CHAR(HIRE_DATE,'MM') IN ('03','04','05') Then 'YAZ'
    When TO_CHAR(HIRE_DATE,'MM') IN ('06','07','08') Then 'YAY'
    When TO_CHAR(HIRE_DATE,'MM') IN ('09','10','11') Then 'Payiz'
End fesil
from hr.EMPLOYEES

-- 2
Select EMPLOYEE_ID,FIRST_NAME||' '||LAST_NAME as FullName,HIRE_DATE,
CASE
    When TO_CHAR(HIRE_DATE,'MM') IN ('12','01','02') Then 'QIŞ'
    When TO_CHAR(HIRE_DATE,'MM') IN ('03','04','05') Then 'YAZ'
    When TO_CHAR(HIRE_DATE,'MM') IN ('06','07','08') Then 'YAY'
    When TO_CHAR(HIRE_DATE,'MM') IN ('09','10','11') Then 'Payiz'
End AS fesil
,employee_id, department_id, salary,
       CASE
           WHEN department_id = 30 THEN salary + 200
           WHEN department_id = 60 THEN salary + 100
           ELSE salary
       END AS maas_artimi
FROM hr.employees;
from hr.EMPLOYEES
Where TO_CHAR(HIRE_DATE,'MM')
IN ('03','04','05','09','10','11')

-- 4
SELECT * from HR.EMPLOYEES
WHERE DEPARTMENT_ID IN (
    SELECT DEPARTMENT_ID FROM HR.EMPLOYEES
    GROUP BY DEPARTMENT_ID
    HAVING AVG(SALARY)=(
    SELECT MAX(AVG(SALARY)) FROM HR.EMPLOYEES
    group by DEPARTMENT_ID
)

)
-- 5
SELECT * from hr.EMPLOYEES
WHERE SALARY=(
SELECT MAX(SALARY)from hr.EMPLOYEES
)

-- 6
SELECT FIRST_NAME||' '||LAST_NAME AS FULL_NAME,HIRE_DATE,DEPARTMENT_ID,SALARY,
CASE
    WHEN TO_CHAR(HIRE_DATE,'YYYY') IN('2000','2001','2002') THEN SALARY+SALARY*10/100
    WHEN TO_CHAR(HIRE_DATE,'YYYY') IN ('2003','2004','2005')THEN SALARY+SALARY*20/100
END AS MAAS_ARTIMI

 FROM HR.EMPLOYEES
