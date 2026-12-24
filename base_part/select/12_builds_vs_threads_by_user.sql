-- Пользователи, у которых число сборок не совпадает с числом тредов.
SELECT
COALESCE(b.author_id, t.author_id) AS user_id,
u.user_nickname,
COALESCE(b.builds_count, 0) AS builds_count,
COALESCE(t.threads_count, 0) AS threads_count
FROM (
SELECT
build_author_id AS author_id,
COUNT(*) AS builds_count
FROM ammo_build
GROUP BY build_author_id
) b
FULL OUTER JOIN (
SELECT
thrd_author_id AS author_id,
COUNT(*) AS threads_count
FROM thread
GROUP BY thrd_author_id
) t ON t.author_id = b.author_id
LEFT JOIN users u ON u.user_id = COALESCE(b.author_id, t.author_id)
WHERE COALESCE(b.builds_count, 0) <> COALESCE(t.threads_count, 0)
ORDER BY builds_count DESC, threads_count DESC, user_id
