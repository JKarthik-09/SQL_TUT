#The where clause 
#this where clause is used to filter our records/ our rows of data 

#where the select statement is helpful in filtering the actual columns and select the data in it 

#so, the where clause in short returns a row as an output

Select*
From 
parks_and_recreation.employee_demographics;

#know the above is the general statement where it selects all 

#what if we add a condition like select the people whose age is greater than 30

select *
From 
parks_and_recreation.employee_demographics 
where age>35;

#so as we can see in the above statement we have used a condition based on that 
#we have retrived the data and in the condition we have used some operator..called comparison operator)

#know let us see the list of comparision operators in SQL 
# >,<.=,>=,<=,<> (these are the operators that are beign used as comaprision operators)

#Q1) print a person who has name tom 
Select first_name,
last_name,
age
From 
parks_and_recreation.employee_demographics
where first_name = 'Tom';

#as we can see above we have selected the required name from the above table via equal to (=) operator


Select *
From 
parks_and_recreation.employee_salary;
#execute this statment 


#Q2) Now select employee name and person occupation with their employee id and whose salary is greater than 50000

Select employee_id,
first_name,
occupation,salary
From parks_and_recreation.employee_salary
Where employee_salary.salary<50000;

#so from the above we have used another comparision operator as well 

#Q3) print all the men employee

Select *
From parks_and_recreation.employee_demographics
where gender <> 'Female';

#so this is the not equals to in SQL language and these are some of the way of using the comparision operators 


-- Now let us try our where query with Logical opeartors 

#AND OR NOT these are the logical operators

#if we want our output to satisfy multiple set of conditions 
#to combine the multiple conditions we use this logical ooperators

#Q) print a person whose age is greater than 40 and is a male 

Select first_name,
age,
gender
From parks_and_recreation.employee_demographics
where (age>40) and (gender='Male');


#Q) Select an employee whose salary is greater than 60k or occupation is Office manager

select*
From parks_and_recreation.employee_salary
Where (salary>=60000) or (occupation='Office Manager');


#Usage of chained or mutilple logical statments with PEMDAS rule 

select 
first_name , last_name,
age 
From parks_and_recreation.employee_demographics
where (last_name='Traeger' and gender='Male') or age>=40;

#so here in the above statement we have used multiple logical statements which are combined to give a resultatnt output


-- Like statement 
-- it is a very unique statment where we are looking for patterns not a match 
-- which has two attributes in it % and _ 

Select 
first_name,
last_name,
occupation,salary
From parks_and_recreation.employee_salary
where occupation  like 'D%';

-- so here d% means starts with d and anyting after d is fine 
-- if %d% means anything before and after but in middle is d
-- then what is _ means? 

Select 
first_name,
occupation, salary
From parks_and_recreation.employee_salary
Where occupation like 'N____';

-- now in the above we can say that the ouput after N contains exact four letters not more not less each _ means a letter 
-- we use underscore when we are sure about the output..

# Also we can use the combination for both of them 

#Q) retrive the people whose birthday is in 1980's

Select 
first_name,
last_name,
birth_date
From parks_and_recreation.employee_demographics
Where (birth_date Like '198_%') and (gender ='Male');

-- Here we have used % and _ attributes in like where 
-- we have said that retrive whose birth day year is in 1980's so we have clarity that era belongs to 1980
-- but can include all of them as well so for conformed numbers we use 198 and there is only another number hardly and after that month and date can be 
-- anything  so in short the like statement looks for a specific sequence in the column and retrive it 





