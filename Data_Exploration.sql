/* 2. Data Exploration Using Joins
Data Presentation Guidelines for the following query 
●Format currency values to 2 decimal places.
●Use aliases for column names (e.g., AS total_revenue).
●Sort results appropriately (e.g., highest total_spent first).
*/

SELECT l.learner_id AS learner_id, l.full_name AS learner_name,
FORMAT(SUM(p.quantity * c.unit_price), 2) AS total_spent
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
ORDER BY SUM(p.quantity * c.unit_price) DESC;


/*
Use SQL INNER JOIN, LEFT JOIN, and RIGHT JOIN to:

●Combine learner, course, and purchase data.
●Display each learner’s purchase details (course name, category, quantity, total amount, and purchase date).
*/

-- (INNER JOIN)

SELECT l.full_name AS learner_name, c.course_name AS course_name,
c.category AS course_category, p.quantity AS quantity,
FORMAT(p.quantity * c.unit_price, 2) AS total_amount, p.purchase_date AS purchase_date
FROM purchases p
INNER JOIN learners l ON l.learner_id = p.learner_id
INNER JOIN courses c  ON c.course_id = p.course_id
ORDER BY p.purchase_date;


-- LEFT JOIN

SELECT 
l.full_name AS learner_name, c.course_name AS course_name,
c.category AS course_category, p.quantity AS quantity,
FORMAT(p.quantity * c.unit_price, 2) AS total_amount, p.purchase_date AS purchase_date
FROM learners l
LEFT JOIN purchases p ON p.learner_id = l.learner_id
LEFT JOIN courses c ON c.course_id = p.course_id
ORDER BY p.purchase_date;


-- RIGHT JOIN

SELECT
l.full_name AS learner_name, c.course_name AS course_name,
c.category AS course_category, p.quantity AS quantity,
FORMAT(p.quantity * c.unit_price, 2) AS total_amount, p.purchase_date AS purchase_date
FROM purchases p 
RIGHT JOIN courses c ON c.course_id = p.course_id
RIGHT JOIN learners l ON l.learner_id = p.learner_id;

 
/* 3. Analytical Queries
	Write SQL queries to answer the following questions: */

-- Q1. Display each learner’s total spending (quantity × unit_price) along with their country.
  
SELECT l.full_name AS learner_name, l.country,
FORMAT(SUM(p.quantity * c.unit_price), 2) AS total_spending
FROM learners l
LEFT JOIN purchases p ON l.learner_id = p.learner_id
LEFT JOIN courses c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
ORDER BY total_spending DESC;


-- Q2. Find the top 3 most purchased courses based on total quantity sold.

SELECT l.full_name AS learner_name, c.course_name AS course_name, p.quantity AS quantity
FROM purchases p
INNER JOIN learners l ON p.learner_id = l.learner_id
INNER JOIN courses c  ON p.course_id = c.course_id
ORDER BY p.quantity DESC 
LIMIT 3;


-- Q3. Show each course category’s total revenue and the number of unique learners who purchased from that category.

SELECT c.category AS course_category,
FORMAT(SUM(p.quantity * c.unit_price), 2) AS total_revenue,
COUNT(DISTINCT p.learner_id) AS unique_learners
FROM purchases p
JOIN courses c ON p.course_id = c.course_id
GROUP BY c.category
ORDER BY SUM(p.quantity * c.unit_price) DESC;


-- Q4. List all learners who have purchased courses from more than one category.

SELECT l.learner_id, l.full_name AS learner_name,
COUNT(DISTINCT c.category) AS category_count
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING COUNT(DISTINCT c.category) > 1;


-- Q5. Identify courses that have not been purchased at all.

SELECT c.course_id, c.course_name, c.category, c.unit_price
FROM courses c
LEFT JOIN purchases p ON c.course_id = p.course_id
WHERE p.course_id IS NULL;