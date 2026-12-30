-- Треды за последние 30 дней: автор, число комментариев и сборка из шапки.
SELECT
t.thrd_id,
u.user_nickname AS thread_author,
t.thrd_text,
COUNT(c.comment_id) AS comments_count,
ab.build_name,
t.thrd_date
FROM thread t
JOIN users u ON u.user_id = t.thrd_author_id
LEFT JOIN ammo_build ab ON ab.build_id = t.thrd_build_id
LEFT JOIN comment_thread c ON c.comment_thrd_id = t.thrd_id
WHERE t.thrd_date >= NOW() - INTERVAL '30 days'
GROUP BY t.thrd_id, u.user_nickname, t.thrd_text, ab.build_name, t.thrd_date
ORDER BY t.thrd_date DESC
