"Bütün işçiləri göstər.

Yalnız salary > 3000 olan işçiləri göstər.

department_id = 10 olan işçiləri göstər.

İşçiləri maaşa görə azalan sırada düz.

Ən yüksək maaşı tap."





select first_name,last_name,concat(first_name,' ',last_name) as full_name from hr.employees

select concat(first_name,' ',last_name) from hr.employees
where salary>3000

select first_name from hr.employees
where department_id=10

select first_name,salary from hr.employees
order by salary desc

select max(salary) from hr.employees

select salary from hr.employees
order by salary desc
fetch first 1 rows only


"Hər department_id üçün bütün işçilərin maaşlarının cəmini tap."
select department_id,sum(salary) from hr.employees
group by department_id

"Yalnız ümumi maaşı 5000-dən çox olan departamentləri göstər."
select department_id from hr.employees
where salary>5000

"Ən yüksək ümumi maaş cəminə sahib olan departamenti tap."
select department_id,sum(salary) from hr.employees
group by department_id
order by sum(salary) desc
fetch first 1 rows only


select * from hr.employees
"hire_date 2013-cü ilə aid olan işçiləri göstər."
select first_name,extract(year from hire_date) from hr.employees
where extract(year from hire_date)='2013'

"hire_date-ə görə hər ay neçə işçi işə qəbul olunub, onu tap."
select count(first_name),extract(month from hire_date) month_ ,
case
    when extract(month from hire_date)=1 then 'January'
    when extract(month from hire_date)=2 then 'February'
    when extract(month from hire_date)=3 then 'March'
    when extract(month from hire_date)=4 then 'April'
    when extract(month from hire_date)=5 then 'May' 
    when extract(month from hire_date)=6 then 'June'
    when extract(month from hire_date)=7 then 'July'
    when extract(month from hire_date)=8 then 'August'
    when extract(month from hire_date)=9 then 'September'
    when extract(month from hire_date)=10 then 'October'
    when extract(month from hire_date)=11 then 'November'
    when extract(month from hire_date)=12 then 'December'
end as "Month_of_Year"
from hr.employees
group by  extract(month from hire_date)


"Hər işçinin adını və departament adını göstər.

"IT" departamentində işləyən işçiləri göstər.

Hər departament üzrə orta maaşı tap.

Orta maaşı 4000-dən çox olan departamentləri göstər."

select e.first_name,d.department_name from hr.employees e 
join
hr.departments d on e.department_id=d.department_id

select e.first_name,d.department_name from hr.employees e join
hr.departments d on e.department_id=d.department_id and d.department_name='IT'

select avg(e.salary),d.department_name from hr.employees e join
hr.departments d on e.department_id=d.department_id
group by d.department_name


select avg(e.salary),d.department_name from hr.employees e join
hr.departments d on e.department_id=d.department_id
group by d.department_name
having avg(e.salary)>4000

"Ümumi orta maaşı tap və ondan çox maaş alan işçiləri göstər."

select salary,first_name from hr.employees
where salary>(select avg(salary) from hr.employees)



"employees cədvəlində ən yüksək salary olan işçini göstər."

select  first_name,salary from hr.employees
where salary=(select max(salary) from hr.employees)

"Minimum maaşı tap və həmin işçinin first_name və last_name-ini göstər."

select first_name,last_name,salary from hr.employees
where salary=(select min(salary) from hr.employees)

"departments cədvəlində elə departamentləri tap ki, employees cədvəlində həmin department_id mövcud olmasın."

SELECT department_id
FROM hr.departments
WHERE department_id NOT IN (
    SELECT department_id
    FROM hr.employees
)

"Hər departament üzrə orta maaşı hesabla və yalnız 4000-dən çox olanları göstər."

select department_id,salary from hr.employees
where department_id in(select department_id from hr.employees group by department_id having avg(salary)>4000)




"Hər departamentdə ən çox maaş alan işçini tap.

Maaşa görə 2-ci ən yüksək maaşı tap.

Son 3 ayda işə qəbul olunan işçiləri göstər.

5-dən çox işçisi olan departamentləri tap."



select department_id,first_name,salary from hr.employees e
where salary=(select max(salary) from hr.employees s
where e.department_id=s.department_id)


select salary from hr.employees
where salary<(select max(salary) from hr.employees)
order by salary desc
fetch first 1 rows only





select hire_date from hr.employees
order by hire_date desc

select first_name,extract(month from hire_date) month_ ,
case
    when extract(month from hire_date)=1 then 'January'
    when extract(month from hire_date)=2 then 'February'
    when extract(month from hire_date)=3 then 'March'
    when extract(month from hire_date)=4 then 'April'
    when extract(month from hire_date)=5 then 'May' 
    when extract(month from hire_date)=6 then 'June'
    when extract(month from hire_date)=7 then 'July'
    when extract(month from hire_date)=8 then 'August'
    when extract(month from hire_date)=9 then 'September'
    when extract(month from hire_date)=10 then 'October'
    when extract(month from hire_date)=11 then 'November'
    when extract(month from hire_date)=12 then 'December'
end as "Month_of_Year"
from hr.employees
where extract(month from hire_date) in(2,3,4)


select department_id,count(first_name) from hr.employees
group by department_id
having count(first_name)>5