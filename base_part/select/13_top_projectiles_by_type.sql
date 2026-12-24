-- Топ-3 самых тяжёлых снаряда в каждом типе.
SELECT
*
FROM (
SELECT
p.proj_type,
p.proj_model,
m.manufacturer_name,
c.caliber_wid || '/' || c.caliber_len AS caliber,
p.proj_weight,
p.proj_cost,
RANK() OVER (PARTITION BY p.proj_type ORDER BY p.proj_weight DESC) AS weight_rank
FROM projectile p
JOIN manufacturer m ON m.manufacturer_id = p.proj_manufacturer_id
JOIN caliber c ON c.caliber_id = p.proj_caliber_id
) ranked
WHERE weight_rank <= 3
ORDER BY proj_type, weight_rank, proj_model
