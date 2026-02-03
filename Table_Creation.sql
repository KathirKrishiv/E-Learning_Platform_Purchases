/* 
1. Create the database and schema. Populate the Schema:
●Create a Database for this project and
●Create all three tables in MySQL with appropriate data types and relationships.
*/

CREATE DATABASE elearning;

USE elearning;

CREATE TABLE learners (learner_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(150) NOT NULL,
country VARCHAR(100) NOT NULL);


CREATE TABLE courses (course_id INT AUTO_INCREMENT PRIMARY KEY,
course_name VARCHAR(150) NOT NULL, category VARCHAR(100),
unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price > 0));


CREATE TABLE purchases (purchase_id INT AUTO_INCREMENT PRIMARY KEY,
learner_id INT NOT NULL, course_id INT NOT NULL, quantity INT NOT NULL CHECK (quantity > 0),
purchase_date DATE DEFAULT (CURRENT_DATE),

CONSTRAINT fk_learner
FOREIGN KEY (learner_id)
REFERENCES learners(learner_id)
ON DELETE CASCADE
ON UPDATE CASCADE,

CONSTRAINT fk_course
FOREIGN KEY (course_id)
REFERENCES courses(course_id)
ON DELETE CASCADE
ON UPDATE CASCADE
);