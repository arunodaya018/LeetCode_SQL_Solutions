-- LeetCode 570: Managers with at Least 5 Direct Reports
-- Difficulty: Medium
-- Topic: Aggregations (GROUP BY, HAVING), Self Join
-- Database: MySQL

SELECT m.name
FROM Employee e
JOIN Employee m
ON e.managerId = m.id
GROUP BY m.id
HAVING COUNT(*) >= 5;
