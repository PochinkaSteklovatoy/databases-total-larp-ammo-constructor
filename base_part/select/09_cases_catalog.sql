-- Каталог гильз с ценой: производитель, калибр, тип гнезда и материал.
SELECT
cc.case_model,
m.manufacturer_name,
c.caliber_wid || '/' || c.caliber_len AS caliber,
bps.bps_type AS primer_slot,
cc.case_material,
cc.case_weight,
cc.case_cost
FROM cartridge_case cc
JOIN manufacturer m ON m.manufacturer_id = cc.case_manufacturer_id
JOIN caliber c ON c.caliber_id = cc.case_caliber_id
JOIN book_primer_slot bps ON bps.book_primer_slot_id = cc.case_primer_slot_id
WHERE cc.case_cost IS NOT NULL
ORDER BY cc.case_cost DESC, cc.case_model
LIMIT 15
