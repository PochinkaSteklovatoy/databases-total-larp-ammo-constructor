-- Представление калибра патрона
CREATE VIEW Caliber_view AS
SELECT
    caliber_id,
    caliber_wid,
    caliber_len,
    caliber_wid || '/' || caliber_len AS caliber_name -- Весь VIEW нужен только чтобы нормально выводить полное название калибра, избежав проблем парсинга и нормализации
FROM Caliber;

CREATE VIEW Cartridge_case_view AS
SELECT
    cc.cartridge_case_id AS cartridge_case_id,
    man.manufacturer_name AS case_manufacturer,
    man.manufacturer_link AS case_manufacturer_link,
    cal_v.caliber_name AS case_caliber,
    bps.bps_type AS case_primer_slot,
    cc.case_model AS case_model,
    cc.case_length AS case_length,
    cc.case_width AS case_width,
    cc.case_material AS case_material,
    cc.case_weight AS case_weight,
    cc.case_cost AS case_cost
FROM cartridge_case cc
JOIN manufacturer man ON man.manufacturer_id = cc.case_manufacturer_id
JOIN caliber_view cal_v ON cal_v.caliber_id = cc.case_caliber_id
JOIN book_primer_slot bps ON bps.book_primer_slot_id = cc.case_primer_slot_id;

CREATE VIEW Primer_view AS
SELECT
    primer.primer_id AS primer_id,
    man.manufacturer_name AS prim_manufacturer,
    man.manufacturer_link AS prim_manufacturer_link,
    bps.bps_type AS prim_slot_type,
    primer.prim_model AS prim_model,
    primer.prim_power AS prim_power,
    primer.prim_weight AS prim_weight,
    primer.prim_cost AS prim_cost
FROM primer
JOIN manufacturer man ON man.manufacturer_id = primer.prim_manufacturer_id
JOIN book_primer_slot bps ON bps.book_primer_slot_id = primer.prim_slot_type;

CREATE VIEW Wad_n_cup_view AS
SELECT
    wc.wad_n_cup_id AS wad_n_cup_id,
    man.manufacturer_name AS wad_manufacturer,
    man.manufacturer_link AS wad_manufacturer_link,
    cal_v.caliber_name AS wad_caliber,
    wc.wad_model AS wad_model,
    wc.wad_type AS wad_type,
    wc.wad_weight AS wad_weight,
    wc.wad_cost AS wad_cost
FROM wad_n_cup wc
JOIN manufacturer man ON man.manufacturer_id = wc.wad_manufacturer_id
JOIN caliber_view cal_v ON cal_v.caliber_id = wc.wad_caliber_id;

CREATE VIEW Projectile_view AS
SELECT
    pro.projectile_id AS projectile_id,
    man.manufacturer_name AS proj_manufacturer,
    man.manufacturer_link AS proj_manufacturer_link,
    cal_v.caliber_name AS proj_caliber,
    pro.proj_model AS proj_model,
    pro.proj_type AS proj_type,
    pro.proj_weight AS proj_weight,
    pro.proj_cost AS proj_cost
FROM projectile pro
JOIN manufacturer man ON man.manufacturer_id = pro.proj_manufacturer_id
JOIN caliber_view cal_v ON cal_v.caliber_id = pro.proj_caliber_id;

CREATE VIEW Powder_view AS
SELECT
    po.powder_id AS powder_id,
    man.manufacturer_name AS powd_manufacturer,
    man.manufacturer_link AS powd_manufacturer_link,
    po.powd_model AS powd_model,
    po.powd_density AS powd_density,
    po.powd_cost AS powd_cost
FROM powder po
JOIN manufacturer man ON man.manufacturer_id = po.powd_manufacturer_id;

