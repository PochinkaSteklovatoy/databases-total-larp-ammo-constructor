-- Производители, выпускающие одновременно порох и капсюли.
SELECT
m.manufacturer_name,
COUNT(DISTINCT p.powder_id) AS powders_count,
COUNT(DISTINCT pr.primer_id) AS primers_count
FROM manufacturer m
JOIN powder p ON p.powd_manufacturer_id = m.manufacturer_id
JOIN primer pr ON pr.prim_manufacturer_id = m.manufacturer_id
GROUP BY m.manufacturer_id, m.manufacturer_name
ORDER BY powders_count DESC, primers_count DESC
