-- Пары сборок с одинаковым набором компонентов.
SELECT
a.build_id AS build_id_1,
a.build_name AS build_name_1,
author_a.user_nickname AS author_1,
b.build_id AS build_id_2,
b.build_name AS build_name_2,
author_b.user_nickname AS author_2
FROM ammo_build a
JOIN ammo_build b ON a.build_id < b.build_id AND a.build_cartridge_case_id = b.build_cartridge_case_id AND a.build_projectile_id = b.build_projectile_id AND a.build_powder_id = b.build_powder_id AND a.build_primer_id = b.build_primer_id AND a.build_wad_or_wadcup_id IS NOT DISTINCT FROM b.build_wad_or_wadcup_id AND a.build_cup_id IS NOT DISTINCT FROM b.build_cup_id
JOIN users author_a ON author_a.user_id = a.build_author_id
JOIN users author_b ON author_b.user_id = b.build_author_id
ORDER BY a.build_id, b.build_id
