-- Prérequis : Stage et table créés

USE DATABASE commerce_db;
USE SCHEMA raw;
USE WAREHOUSE demo_wh;


-- Charger
COPY INTO TB_TYPE_CLIENT
FROM @stage_type_client
FILE_FORMAT = ff_csv_pipe
ON_ERROR = 'CONTINUE'
FORCE = FALSE;

-- Vérifier
SELECT COUNT(*) as nb_lignes FROM TB_TYPE_CLIENT;
SELECT * FROM TB_TYPE_CLIENT LIMIT 5;