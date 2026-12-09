-- LeetCode 184: Department Highest Salary
-- Difficulty: Medium
-- Topic: Subqueries (Correlated Subquery), JOIN
-- Database: MySQL

SELECT d.name AS Department, 
       e.name AS Employee, 
       e.salary AS Salary
FROM Employee e
JOIN Department d ON e.departmentId = d.id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM Employee
    WHERE departmentId = e.departmentId
);
