-- LeetCode 185: Department Top Three Salaries
-- Difficulty: Hard
-- Topic: Window Functions
-- Database: MySQL

SELECT
    d.name AS Department,
    e.name AS Employee,
    e.salary AS Salary
FROM (
    SELECT
        name,
        salary,
        departmentId,
        DENSE_RANK() OVER (
            PARTITION BY departmentId
            ORDER BY salary DESC
        ) AS rnk
    FROM Employee
) AS e
JOIN Department AS d
    ON e.departmentId = d.id
WHERE e.rnk <= 3;
