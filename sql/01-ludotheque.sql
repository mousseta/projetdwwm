-- =====================================================================
-- FR : Script d'initialisation de la base ludotheque.
--      Exécuté automatiquement par MySQL au PREMIER démarrage du Codespace.
--      (C'est le script de l'étape 2.3 du TP.)
--      Pour le rejouer : onglet SQL de phpMyAdmin, ou dans le terminal :
--        mysql -u root < sql/01-ludotheque.sql
-- EN : Initialisation script of the ludotheque database.
--      Run automatically by MySQL on the FIRST start of the Codespace.
--      (It is the script of step 2.3 of the lab.)
--      To run it again: SQL tab of phpMyAdmin, or in the terminal:
--        mysql -u root < sql/01-ludotheque.sql
-- =====================================================================

DROP DATABASE IF EXISTS ludotheque;
CREATE DATABASE ludotheque CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ludotheque;

CREATE TABLE jeu (
    id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
    code        VARCHAR(10)  NOT NULL UNIQUE,
    titre       VARCHAR(100) NOT NULL,
    joueurs_min TINYINT UNSIGNED NOT NULL,
    joueurs_max TINYINT UNSIGNED NOT NULL,
    age_min     TINYINT UNSIGNED NOT NULL,
    etat        ENUM('complet', 'incomplet') NOT NULL DEFAULT 'complet',
    PRIMARY KEY (id)
) ENGINE = InnoDB;

CREATE TABLE adherent (
    id        INT UNSIGNED NOT NULL AUTO_INCREMENT,
    numero    VARCHAR(10)  NOT NULL UNIQUE,
    nom       VARCHAR(50)  NOT NULL,
    prenom    VARCHAR(50)  NOT NULL,
    telephone VARCHAR(20)  NOT NULL,
    email     VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
) ENGINE = InnoDB;

CREATE TABLE pret (
    id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
    date_pret   DATE NOT NULL,
    date_retour DATE NULL DEFAULT NULL,
    id_adherent INT UNSIGNED NOT NULL,
    id_jeu      INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_pret_adherent FOREIGN KEY (id_adherent)
        REFERENCES adherent (id) ON DELETE RESTRICT,
    CONSTRAINT fk_pret_jeu FOREIGN KEY (id_jeu)
        REFERENCES jeu (id) ON DELETE RESTRICT
) ENGINE = InnoDB;

INSERT INTO jeu (code, titre, joueurs_min, joueurs_max, age_min, etat) VALUES
    ('JEU-001', 'Dixit', 3, 8, 8, 'complet'),
    ('JEU-002', 'Les Aventuriers du Rail', 2, 5, 8, 'complet'),
    ('JEU-003', 'Carcassonne', 2, 5, 7, 'incomplet'),
    ('JEU-004', 'Skyjo', 2, 8, 8, 'complet'),
    ('JEU-005', 'Azul', 2, 4, 8, 'complet');

INSERT INTO adherent (numero, nom, prenom, telephone, email) VALUES
    ('ADH-001', 'Dubois', 'Léa', '06 12 34 56 78', 'lea.dubois@exemple.fr'),
    ('ADH-002', 'Martin', 'Hugo', '06 23 45 67 89', 'hugo.martin@exemple.fr'),
    ('ADH-003', 'Petit', 'Camille', '06 34 56 78 90', 'camille.petit@exemple.fr');

INSERT INTO pret (date_pret, date_retour, id_adherent, id_jeu) VALUES
    ('2026-11-02', '2026-11-20', 1, 1),
    ('2026-11-25', NULL, 2, 3);
