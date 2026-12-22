BEGIN;

INSERT INTO users (id, username, email, password_hash)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'mehdi', 'mehdi@example.com', 'seed-placeholder-1'),
(2, 'sara', 'sara@example.com', 'seed-placeholder-2'),
(3, 'adam', 'adam@example.com', 'seed-placeholder-3'),
(4, 'lily', 'lily@example.com', 'seed-placeholder-4'),
(5, 'david', 'david@example.com', 'seed-placeholder-5');


INSERT INTO categories (id, name, description)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'Python', 'Python programming tutorials and guides'),
(2, 'Web Development', 'Backend and web application development'),
(3, 'Databases', 'Database design, SQL, and database management'),
(4, 'API Development', 'REST APIs, endpoints, and API best practices'),
(5, 'Software Engineering', 'Software design, testing, and development practices');


INSERT INTO tags (id, name)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'Beginner'),
(2, 'Advanced'),
(3, 'Python'),
(4, 'Django'),
(5, 'PostgreSQL'),
(6, 'REST API'),
(7, 'Authentication'),
(8, 'Testing'),
(9, 'Database Design'),
(10, 'Best Practices');


INSERT INTO documents
    (id, title, content, user_id, category_id)
OVERRIDING SYSTEM VALUE
VALUES
(1, 'Introduction to Python',
 'Learn Python basics, variables, data types, conditions, and loops.',
 1, 1),

(2, 'Understanding Python Functions',
 'Learn how to define functions, pass arguments, return values, and reuse code.',
 2, 1),

(3, 'Python Lists and Dictionaries',
 'A practical guide to storing, accessing, and modifying collections in Python.',
 3, 1),

(4, 'Object-Oriented Programming in Python',
 'Understand classes, objects, inheritance, encapsulation, and polymorphism.',
 1, 1),

(5, 'Python Exception Handling',
 'Learn how to handle runtime errors using try, except, else, and finally.',
 4, 1),

(6, 'Getting Started with Django',
 'Learn how to create a Django project, configure settings, and run a development server.',
 2, 2),

(7, 'Django Models and Migrations',
 'Understand Django models, fields, migrations, and how Django maps models to database tables.',
 3, 2),

(8, 'Django Views and URL Routing',
 'Learn how URL patterns connect incoming requests to Django views.',
 4, 2),

(9, 'Django Authentication',
 'Learn user registration, login, logout, password hashing, and permission management.',
 1, 2),

(10, 'Building REST APIs with Django REST Framework',
 'Create serializers, API views, endpoints, and responses using Django REST Framework.',
 5, 4),

(11, 'Introduction to PostgreSQL',
 'Understand relational databases, tables, rows, columns, and basic PostgreSQL commands.',
 3, 3),

(12, 'SQL SELECT Queries',
 'Learn how to retrieve database records using SELECT, WHERE, ORDER BY, and LIMIT.',
 2, 3),

(13, 'Database Relationships',
 'Understand one-to-one, one-to-many, and many-to-many relationships.',
 1, 3),

(14, 'Database Normalization',
 'Learn first, second, and third normal forms and how normalization reduces data redundancy.',
 5, 3),

(15, 'PostgreSQL Primary and Foreign Keys',
 'Understand primary keys, foreign keys, referential integrity, and constraints.',
 4, 3),

(16, 'REST API Fundamentals',
 'Learn HTTP methods, status codes, resources, endpoints, and REST principles.',
 5, 4),

(17, 'API Authentication and Authorization',
 'Understand how APIs authenticate users and control access to protected resources.',
 2, 4),

(18, 'Unit Testing in Python',
 'Learn how to write and run unit tests using Python testing tools.',
 3, 5),

(19, 'Software Development Best Practices',
 'Explore readable code, separation of concerns, maintainability, and documentation.',
 4, 5),

(20, 'Introduction to Software Testing',
 'Understand manual testing, automated testing, test cases, and software quality.',
 5, 5);


INSERT INTO document_tags (document_id, tag_id)
VALUES
-- Python documents
(1, 1), (1, 3),
(2, 1), (2, 3), (2, 10),
(3, 1), (3, 3),
(4, 2), (4, 3),
(5, 1), (5, 3), (5, 10),

-- Django documents
(6, 1), (6, 4),
(7, 4), (7, 5), (7, 9),
(8, 4), (8, 6),
(9, 4), (9, 7),
(10, 4), (10, 6), (10, 8),

-- PostgreSQL and database documents
(11, 1), (11, 5),
(12, 1), (12, 5),
(13, 9),
(14, 2), (14, 9),
(15, 5), (15, 9),

-- API documents
(16, 1), (16, 6),
(17, 2), (17, 6), (17, 7),

-- Software engineering documents
(18, 1), (18, 3), (18, 8),
(19, 2), (19, 10),
(20, 1), (20, 8);

COMMIT;