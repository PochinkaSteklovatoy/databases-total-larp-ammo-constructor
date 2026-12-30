-- Сама таблица
SELECT
build_name,
users.user_nickname,
cal_v.caliber_name,
cc.case_model,
proj.proj_model,
powd.powd_model,
prim.prim_model,
wadcup.wad_model,
cup.wad_model,
build_powder_height,
build_weight,
build_cost
FROM Ammo_build ab
JOIN users ON users.user_id = ab.build_author_id
JOIN caliber_view cal_v ON cal_v.caliber_id = ab.build_caliber_id
JOIN cartridge_case cc ON cc.cartidge_case_id = ab.build_cartridge_case_id
JOIN projectile proj ON proj.projectile_id = ab.build_projectile_id
JOIN powder powd ON powd.powder_id = ab.build_powder_id
JOIN primer prim ON prim.primer_id = ab.build_primer_id
LEFT JOIN wad_n_cup wadcup ON wadcup.wad_n_cup_id = ab.build_wad_or_wadcup_id
LEFT JOIN wad_n_cup cup ON cup.wad_n_cup_id = ab.build_cup_id