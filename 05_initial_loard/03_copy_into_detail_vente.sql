-- Prérequis : Stage et table créés

USE DATABASE commerce_db;
USE SCHEMA raw;
USE WAREHOUSE demo_wh;


-- Charger
COPY INTO TB_DETAIL_VENTE
FROM @stage_detail_vente
FILE_FORMAT = ff_csv_pipe
ON_ERROR = 'CONTINUE'
FORCE = FALSE;

-- Vérifier
SELECT COUNT(*) as nb_lignes FROM TB_DETAIL_VENTE;
SELECT * FROM TB_DETAIL_VENTE LIMIT 5;