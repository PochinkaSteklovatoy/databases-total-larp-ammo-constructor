-- Топ-10 комментаторов по числу комментариев с местом в рейтинге.
SELECT
RANK() OVER (ORDER BY COUNT(c.comment_id) DESC) AS place,
u.user_nickname,
COUNT(c.comment_id) AS comments_count,
COUNT(DISTINCT c.comment_thrd_id) AS threads_count
FROM users u
JOIN comment_thread c ON c.comment_author_id = u.user_id
GROUP BY u.user_id, u.user_nickname
ORDER BY comments_count DESC, u.user_nickname
LIMIT 10
