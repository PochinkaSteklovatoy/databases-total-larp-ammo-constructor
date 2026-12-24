-- Активность по месяцам: число тредов и комментариев.
SELECT
COALESCE(t.month, c.month) AS month,
COALESCE(t.threads_count, 0) AS threads_count,
COALESCE(c.comments_count, 0) AS comments_count
FROM (
SELECT
date_trunc('month', thrd_date) AS month,
COUNT(*) AS threads_count
FROM thread
GROUP BY 1
) t
FULL OUTER JOIN (
SELECT
date_trunc('month', comment_date) AS month,
COUNT(*) AS comments_count
FROM comment_thread
GROUP BY 1
) c ON c.month = t.month
ORDER BY month
