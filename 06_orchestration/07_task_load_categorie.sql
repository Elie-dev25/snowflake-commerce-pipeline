  -- ========================================
-- TASK : Charger TB_CATEGORIE
-- ========================================
-- Ordre : 8.1
-- Dépendances : task_master_commerce
-- Niveau : 1 (parallèle avec type_client)

USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE TASK task_load_categorie
  WAREHOUSE = demo_wh
  AFTER task_master_commerce
AS
  COPY INTO TB_CATEGORIE
  FROM @stage_categorie
  FILE_FORMAT = ff_csv_pipe
  FORCE = FALSE;  -- Ne recharge pas les fichiers déjà chargés