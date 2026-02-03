/*
●Insert sample data covering at least:
	4–5 learners
	4–5 courses (spread across multiple categories)
	6–8 purchase records
*/

INSERT INTO learners (full_name, country) VALUES
('Kathiresan', 'India'),
('Krishiv', 'India'),
('John Smith', 'USA'),
('Aryan Varma', 'Malaysia'),
('Jeewantha Sriram', 'Sri Lanka');


INSERT INTO courses (course_name, category, unit_price) VALUES
('Python for Data Science', 'Data Science', 15000),
('SQL Mastery', 'Database', 8000),
('Machine Learning Basics', 'Data Science', 13000),
('Web Development with React', 'Web Development', 10000),
('Data Analytics', 'Analytics', 11000);


INSERT INTO purchases (learner_id, course_id, quantity, purchase_date) VALUES
(1, 1, 1, '2024-01-10'),
(1, 2, 2, '2024-02-15'),
(2, 3, 1, '2024-02-20'),
(3, 4, 1, '2024-03-05'),
(4, 1, 1, '2024-03-18'),
(4, 5, 2, '2024-04-01'),
(5, 2, 1, '2024-04-10'),
(2, 5, 1, '2024-04-15');
