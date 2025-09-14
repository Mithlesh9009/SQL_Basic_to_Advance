CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    join_date DATE,
    manager_id INT
);
# Write a query to assign a unique row number to each employee ordered by their salary in descending order. 
select emp_name,salary,
			row_number() over(order by salary desc) from employees;

# Rank employees based on their salary department-wise. Show the difference between RANK() and DENSE_RANK().
select emp_name,department, salary,
			rank() over (partition by department order by salary desc) as RRANGE,
            dense_rank() over (partition by department order by salary desc) AS DRANGE from employees;

# Divide all employees into 3 salary bands (tiles) using NTILE(3) based on their salary. Show emp_name, salary, and the tile number.            
select emp_name,salary,
			NTILE(3) over(order by salary desc) as tile_number
            from employees;
            
# For each employee, show their name, salary, and the salary of the employee who joined just before them (based on join_date).
select emp_name,
	salary,
    join_date,
    lag(salary) over( order by join_date) as joiningdate from employees;
# For each employee, display their name, salary, and the salary of the next employee (based on join_date).
select emp_name,salary,
			lead(salary) over(order by join_date) from employees;
# Show each employee's name, department, salary, and the average salary of their department using a window function.
select emp_name,
	   department,
       salary,
       avg(salary) over(partition by department ) from employees;
# Display employee name, salary, and cumulative salary total for each department ordered by join_date.
select *,
		sum(salary) over (partition by department order by join_date rows between unbounded preceding and current row) as comulative_Salary  
        from employees;
# For each department, display the employee name and who has the lowest and highest salary using FIRST_VALUE() and LAST_VALUE()
select emp_name,
	   department,
	    salary,
	   FIRST_VALUE(emp_name) over(partition by department order by salary) as lowest_Salary,
       LAST_VALUE(emp_name) over(partition by department order by salary  ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) 
       as higest_Salary from employees;
# Show each employee along with the count of employees who joined before or on the same date in their department.
SELECT
    emp_name,
    department,
    join_date,
    COUNT(*) OVER (
        PARTITION BY department
        ORDER BY join_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS join_rank
FROM
    employees;
# Difference Between Current and Previous Salary For each department, show employee name, salary, and the difference between current and previous employee’s salary using LAG().
SELECT
    emp_name,
    department,
    salary,
    LAG(salary) OVER (
        PARTITION BY department 
        ORDER BY join_date
    ) AS previous_salary,
    
    salary - LAG(salary) OVER (
        PARTITION BY department 
        ORDER BY join_date
    ) AS salary_difference
FROM
    employees;


SELECT * 
FROM EMPLOYEES ; 

DELIMITER $$

CREATE OR replace PROCEDURE CHECK_SAL (IN SALARY INT , OUT RESULT VARCHAR(10) ) 
BEGIN 
IF SAL >= 50000 THEN SET RESULT = 'HIGH' ; 
ELSE SET RESULT = 'LOW' ; 
END IF ; 
END $$; 


CREATE OR REPLACE PROCEDURE CHECK_SAL ( SALARY IN NUMBER , RESULT OUT VARCHAR(10) )
DECLARE 
SALARY := &SALARY
BEGIN
IF SALARY > 5000 THEN SET RESULT := 'HIGH' ;
ELSE SET RESULT := 'LOW' ;
SELECT RESULT OUT RES
FROM EMPLOYEES ; 
END ;
/

ALTER TABLE EMP
ADD RES VARCHAR(10) NOT NULL ; 

SELECT * 
FROM EMPLOYEES ; 
DELIMITER //
CREATE OR REPLACE PROCEDURE CHECK_SAL ( IN SAL INT ) 
BEGIN 
IF SAL > 5000 THEN RETURN 'HIGH' ; 
ELSE RETURN 'LOW' ; 
END IF ; 
END ;
//  
DELIMITER ; 
