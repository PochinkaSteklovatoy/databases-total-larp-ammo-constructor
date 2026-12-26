-- Сборки, у которых отсутствует хотя бы один из компонентов.
SELECT
ab.build_id,
ab.build_name,
u.user_nickname AS author,
CASE WHEN cc.cartridge_case_id IS NULL THEN 'нет' ELSE 'есть' END AS cartridge_case,
CASE WHEN proj.projectile_id IS NULL THEN 'нет' ELSE 'есть' END AS projectile,
CASE WHEN powd.powder_id IS NULL THEN 'нет' ELSE 'есть' END AS powder,
CASE WHEN prim.primer_id IS NULL THEN 'нет' ELSE 'есть' END AS primer,
CASE WHEN wad.wad_n_cup_id IS NULL THEN 'нет' ELSE 'есть' END AS wad_n_cup
FROM ammo_build ab
JOIN users u ON u.user_id = ab.build_author_id
LEFT JOIN cartridge_case cc ON cc.cartridge_case_id = ab.build_cartridge_case_id
LEFT JOIN projectile proj ON proj.projectile_id = ab.build_projectile_id
LEFT JOIN powder powd ON powd.powder_id = ab.build_powder_id
LEFT JOIN primer prim ON prim.primer_id = ab.build_primer_id
LEFT JOIN wad_n_cup wad ON wad.wad_n_cup_id = ab.build_wad_or_wadcup_id
WHERE cc.cartridge_case_id IS NULL
OR proj.projectile_id IS NULL
OR powd.powder_id IS NULL
OR prim.primer_id IS NULL
ORDER BY ab.build_id
