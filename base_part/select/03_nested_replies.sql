-- Вложенные ответы: комментарий-ответ, его родитель, авторы и тред.
SELECT
child.comment_id AS reply_id,
child.comment_text AS reply_text,
reply_author.user_nickname AS reply_author,
parent.comment_id AS parent_id,
parent.comment_text AS parent_text,
parent_author.user_nickname AS parent_author,
t.thrd_id,
t.thrd_text AS thread_text
FROM comment_thread child
JOIN comment_thread parent ON parent.comment_id = child.comment_parent_id
JOIN users reply_author ON reply_author.user_id = child.comment_author_id
JOIN users parent_author ON parent_author.user_id = parent.comment_author_id
JOIN thread t ON t.thrd_id = child.comment_thrd_id
ORDER BY child.comment_id
