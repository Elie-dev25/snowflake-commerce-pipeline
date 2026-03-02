-- Prérequis : Stage et table créés

USE DATABASE commerce_db;
USE SCHEMA raw;
USE WAREHOUSE demo_wh;


-- Charger
COPY INTO TB_PRODUIT
FROM @stage_produit
FILE_FORMAT = ff_csv_pipe
ON_ERROR = 'CONTINUE'
FORCE = FALSE;

-- Vérifier
SELECT COUNT(*) as nb_lignes FROM TB_PRODUIT;
SELECT * FROM TB_PRODUIT LIMIT 5;