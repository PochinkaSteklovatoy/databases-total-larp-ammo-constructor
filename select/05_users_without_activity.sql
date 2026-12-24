-- Пользователи без сборок, тредов и комментариев.
SELECT
u.user_id,
u.user_nickname,
u.user_status
FROM users u
LEFT JOIN ammo_build ab ON ab.build_author_id = u.user_id
LEFT JOIN thread t ON t.thrd_author_id = u.user_id
LEFT JOIN comment_thread c ON c.comment_author_id = u.user_id
WHERE ab.build_id IS NULL
AND t.thrd_id IS NULL
AND c.comment_id IS NULL
ORDER BY u.user_id
