SELECT users.username
FROM users
JOIN (
    SELECT to_user_id, COUNT(*) AS message_count
    FROM messages
    GROUP BY to_user_id
) AS recipient_counts
ON users.id = recipient_counts.to_user_id
ORDER BY
    recipient_counts.message_count DESC,
    users.username ASC
LIMIT 1;