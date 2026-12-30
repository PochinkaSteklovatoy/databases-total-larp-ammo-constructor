-- Пользователи с двумя и более сборками: количество, средняя и суммарная стоимость.
SELECT
u.user_nickname,
COUNT(*) AS builds_count,
ROUND(AVG(ab.build_cost), 2) AS avg_cost,
SUM(ab.build_cost) AS total_cost
FROM users u
JOIN ammo_build ab ON ab.build_author_id = u.user_id
GROUP BY u.user_id, u.user_nickname
HAVING COUNT(*) >= 2
ORDER BY builds_count DESC, total_cost DESC
