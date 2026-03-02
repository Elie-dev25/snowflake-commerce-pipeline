USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE TASK task_load_sous_categorie
  WAREHOUSE = demo_wh
  AFTER task_master_commerce
AS
  COPY INTO TB_SOUS_CATEGORIE
  FROM @stage_sous_categorie
  FILE_FORMAT = ff_csv_pipe
  FORCE = FALSE;  -- Ne recharge pas les fichiers déjà chargés