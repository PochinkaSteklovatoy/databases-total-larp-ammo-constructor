-- Количество сборок и статистика стоимости по производителям пороха.
SELECT
m.manufacturer_name AS powder_manufacturer,
COUNT(ab.build_id) AS builds_count,
ROUND(AVG(ab.build_cost), 2) AS avg_build_cost,
MIN(ab.build_cost) AS min_build_cost,
MAX(ab.build_cost) AS max_build_cost
FROM manufacturer m
JOIN powder p ON p.powd_manufacturer_id = m.manufacturer_id
LEFT JOIN ammo_build ab ON ab.build_powder_id = p.powder_id
GROUP BY m.manufacturer_id, m.manufacturer_name
HAVING COUNT(ab.build_id) > 0
ORDER BY builds_count DESC, avg_build_cost DESC
