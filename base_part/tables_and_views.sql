-- Ребут бд
DROP SCHEMA IF EXISTS public CASCADE;
CREATE SCHEMA IF NOT EXISTS public;

CREATE TABLE Manufacturer (
    manufacturer_id INT GENERATED AlWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_name VARCHAR(100) UNIQUE NOT NULL,
    manufacturer_link VARCHAR(500)
);

CREATE TABLE Caliber (
    caliber_id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caliber_wid VARCHAR(50) NOT NULL,
    caliber_len NUMERIC(3) NOT NULL,
    UNIQUE (caliber_wid, caliber_len)
);

CREATE VIEW Caliber_view AS
SELECT
    caliber_id,
    caliber_wid,
    caliber_len,
    caliber_wid || '/' || caliber_len AS caliber_name
FROM Caliber;

CREATE TABLE Book_primer_slot (
    book_primer_slot_id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    bps_type VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Cartridge_case (
    cartidge_case_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    case_manufacturer_id INT REFERENCES Manufacturer(manufacturer_id),
    case_caliber_id SMALLINT REFERENCES Caliber(caliber_id),
    case_primer_slot_id SMALLINT REFERENCES Book_primer_slot(book_primer_slot_id),
    case_model VARCHAR(50) UNIQUE NOT NULL,
    case_length NUMERIC(5, 2) NOT NULL,
    case_width NUMERIC(5, 2) NOT NULL,
    case_material VARCHAR(50) NOT NULL,
    case_weight NUMERIC(6, 2) NOT NULL,
    case_cost NUMERIC (7, 2)
);

CREATE TABLE Primer (
    primer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    prim_manufacturer_id INT REFERENCES Manufacturer(manufacturer_id) NOT NULL,
    prim_slot_type SMALLINT REFERENCES Book_primer_slot(book_primer_slot_id),
    prim_model VARCHAR(50) NOT NULL,
    prim_power VARCHAR(20) NOT NULL,
    prim_weight NUMERIC(6, 2) NOT NULL,
    prim_cost NUMERIC(7, 2),
    UNIQUE (prim_model, prim_manufacturer_id)
);

CREATE TABLE Wad_n_cup (
    wad_n_cup_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    wad_manufacturer_id INT REFERENCES Manufacturer(manufacturer_id) NOT NULL,
    wad_caliber_id SMALLINT REFERENCES Caliber(caliber_id) NOT NULL,
    wad_model VARCHAR(50) UNIQUE NOT NULL,
    wad_type VARCHAR(20) NOT NULL,
    wad_length NUMERIC(3, 0) NOT NULL,
    wad_weight NUMERIC(6, 2) NOT NULL,
    wad_cost NUMERIC(7, 2)
);

CREATE TABLE Projectile (
    projectile_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    proj_manufacturer_id INT REFERENCES Manufacturer(manufacturer_id) NOT NULL,
    proj_caliber_id SMALLINT REFERENCES Caliber(caliber_id) NOT NULL,
    proj_container_id INT REFERENCES Wad_n_cup(wad_n_cup_id),
    proj_model VARCHAR(50) NOT NULL,
    proj_type VARCHAR(50) NOT NULL,
    proj_weight NUMERIC(6, 2) NOT NULL,
    proj_cost NUMERIC(7, 2),
    UNIQUE (proj_manufacturer_id, proj_caliber_id, proj_model)
);

CREATE TABLE Powder (
    powder_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    powd_manufacturer_id INT REFERENCES Manufacturer(manufacturer_id) NOT NULL,
    powd_model VARCHAR(50) UNIQUE NOT NULL,
    powd_density NUMERIC(4, 3) NOT NULL,
    powd_cost NUMERIC(7, 2)
);

CREATE TABLE Users (
    user_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_nickname VARCHAR(100) UNIQUE NOT NULL,
    user_status VARCHAR(500),
    user_avatar BYTEA
);

CREATE TABLE Auth (
    auth_user_id INT REFERENCES Users(user_id),
    auth_email VARCHAR(100) UNIQUE NULL,
    auth_password_hash TEXT NOT NULL
);

CREATE TABLE Ammo_build (
    build_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    build_name VARCHAR(100)  NOT NULL,
    build_author_id INT REFERENCES Users(user_id) NOT NULL,
    build_caliber_id SMALLINT REFERENCES Caliber(caliber_id) NOT NULL,
    build_cartridge_case_id INT REFERENCES Cartridge_case(cartidge_case_id),
    build_projectile_id INT REFERENCES Projectile(projectile_id),
    build_powder_id INT REFERENCES Powder(powder_id),
    build_primer_id INT REFERENCES Primer(primer_id),
    build_wad_or_wadcup_id INT REFERENCES Wad_n_cup(wad_n_cup_id),
    build_cup_id INT REFERENCES Wad_n_cup(wad_n_cup_id),
    build_powder_height NUMERIC(4, 2),
    build_weight NUMERIC(6, 3),
    build_cost NUMERIC(7, 2)
);

CREATE TABLE Thread (
    thrd_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    thrd_author_id INT REFERENCES Users(user_id) NOT NULL,
    thrd_build_id INT REFERENCES Ammo_build(build_id), 
    thrd_image BYTEA,
    thrd_text VARCHAR(5000) NOT NULL,
    thrd_date TIMESTAMPTZ(2) NOT NULL DEFAULT now()
);

CREATE TABLE Comment_thread (
    comment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    comment_parent_id BIGINT REFERENCES Comment_thread(comment_id),
    comment_thrd_id BIGINT REFERENCES Thread(thrd_id) NOT NULL, 
    comment_author_id INT REFERENCES Users(user_id) NOT NULL,
    comment_build INT REFERENCES Ammo_build(build_id),
    comment_image BYTEA,
    comment_text VARCHAR(5000) NOT NULL,
    comment_date TIMESTAMPTZ(2) NOT NULL DEFAULT now()
);
