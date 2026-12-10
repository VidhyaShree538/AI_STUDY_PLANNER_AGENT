
-- AI Study Planner - SQL Queries

-- 1. Retrieve all registered users
SELECT id, name, email, created_at
FROM users;

-- 2. Find a user using email
SELECT id, name, email
FROM users
WHERE email = ?;

-- 3. Retrieve all chats of a particular user
SELECT id, title, created_at, updated_at
FROM chats
WHERE user_id = ?
ORDER BY updated_at DESC;

-- 4. Retrieve messages from a particular chat
SELECT role, content, created_at
FROM messages
WHERE chat_id = ?
ORDER BY id;

-- 5. Count total chats for each user
SELECT user_id, COUNT(*) AS total_chats
FROM chats
GROUP BY user_id;

-- 6. Retrieve pending study topics
SELECT id, title
FROM topics
WHERE user_id = ? AND completed = 0;

-- 7. Retrieve completed study topics
SELECT id, title, completed_at
FROM topics
WHERE user_id = ? AND completed = 1;

-- 8. Count completed and pending topics
SELECT
    user_id,
    SUM(CASE WHEN completed = 1 THEN 1 ELSE 0 END) AS completed_topics,
    SUM(CASE WHEN completed = 0 THEN 1 ELSE 0 END) AS pending_topics
FROM topics
GROUP BY user_id;

-- 9. Update topic completion status
UPDATE topics
SET completed = ?,
    completed_at = CASE
        WHEN ? = 1 THEN CURRENT_TIMESTAMP
        ELSE NULL
    END
WHERE id = ? AND user_id = ?;

-- 10. Delete a chat
DELETE FROM chats
WHERE id = ? AND user_id = ?;

-- 11. Delete a study topic
DELETE FROM topics
WHERE id = ? AND user_id = ?;
