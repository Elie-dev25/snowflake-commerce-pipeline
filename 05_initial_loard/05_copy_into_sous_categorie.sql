-- Prérequis : Stage et table créés

USE DATABASE commerce_db;
USE SCHEMA raw;
USE WAREHOUSE demo_wh;


-- Charger
COPY INTO TB_SOUS_CATEGORIE
FROM @stage_sous_categorie
FILE_FORMAT = ff_csv_pipe
ON_ERROR = 'CONTINUE'
FORCE = FALSE;

-- Vérifier
SELECT COUNT(*) as nb_lignes FROM TB_SOUS_CATEGORIE;
SELECT * FROM TB_SOUS_CATEGORIE LIMIT 5;