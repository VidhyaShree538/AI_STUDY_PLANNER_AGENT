
-- AI Study Planner - Sample Data
-- All records below are fictional.

-- 1. Sample Users
-- Password fields use placeholders, not real credentials.

INSERT INTO users (name, email, password_hash, salt)
VALUES
('Arun', 'arun@example.com', X'0000', X'1111'),
('Priya', 'priya@example.com', X'0000', X'2222');

-- 2. Sample Chats
INSERT INTO chats (user_id, title)
VALUES
(1, 'Python Learning Plan'),
(1, 'SQL Practice'),
(2, 'Machine Learning Basics');

-- 3. Sample Messages
INSERT INTO messages (chat_id, role, content)
VALUES
(1, 'user', 'Create a Python study timetable.'),
(1, 'assistant', 'Start with Python basics and practice daily.'),
(2, 'user', 'Explain SQL joins.'),
(2, 'assistant', 'SQL joins combine rows from related tables.'),
(3, 'user', 'What is machine learning?'),
(3, 'assistant', 'Machine learning helps systems learn patterns from data.');

-- 4. Sample Study Topics
INSERT INTO topics (user_id, title, completed)
VALUES
(1, 'Python Basics', 1),
(1, 'SQL Joins', 0),
(1, 'Data Structures', 0),
(2, 'Machine Learning', 1),
(2, 'Deep Learning', 0);
