-- Распределение сборок по калибрам и ценовым категориям.
SELECT
c.caliber_wid || '/' || c.caliber_len AS caliber,
CASE
WHEN ab.build_cost IS NULL THEN 'без цены'
WHEN ab.build_cost < 80 THEN 'до 80 руб.'
WHEN ab.build_cost < 120 THEN '80-120 руб.'
ELSE 'от 120 руб.'
END AS price_category,
COUNT(*) AS builds_count,
ROUND(AVG(ab.build_cost), 2) AS avg_cost
FROM ammo_build ab
JOIN caliber c ON c.caliber_id = ab.build_caliber_id
GROUP BY
c.caliber_id,
c.caliber_wid,
c.caliber_len,
CASE
WHEN ab.build_cost IS NULL THEN 'без цены'
WHEN ab.build_cost < 80 THEN 'до 80 руб.'
WHEN ab.build_cost < 120 THEN '80-120 руб.'
ELSE 'от 120 руб.'
END
ORDER BY caliber, price_category
