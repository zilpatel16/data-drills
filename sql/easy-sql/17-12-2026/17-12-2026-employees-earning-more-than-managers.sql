# Link to question: https://leetcode.com/problems/employees-earning-more-than-their-managers/description/

#Initital Approach

# Write your MySQL query statement below
WITH EmplMan as (
    SELECT E.*, Em.salary as ManSalary
    FROM Employee E
    JOIN Employee Em 
    ON E.managerId = Em.id
)
SELECT Emp.name as Employee
FROM EmplMan as Emp
WHERE salary > ManSalary;

#Corrected approach - Usage of only required fields, no extra CTE, similar runtime not much difference just clearer code

SELECT e1.name as Employee
FROM Employee e1
INNER JOIN Employee e2
ON e1.managerId = e2.id
WHERE e1.salary > e2.salary;