-- ========================================
-- CHARGEMENT INITIAL : TB_CATEGORIE
-- ========================================
-- Ordre : 7.1
-- Prérequis : Stage et table créés

USE DATABASE commerce_db;
USE SCHEMA raw;
USE WAREHOUSE demo_wh;


-- TRUNCATE TABLE TB_CATEGORIE;

-- Charger
COPY INTO TB_CATEGORIE
FROM @stage_categorie
FILE_FORMAT = ff_csv_pipe
ON_ERROR = 'CONTINUE'
FORCE = FALSE;

-- Vérifier
SELECT COUNT(*) as nb_lignes FROM TB_CATEGORIE;
SELECT * FROM TB_CATEGORIE LIMIT 5;