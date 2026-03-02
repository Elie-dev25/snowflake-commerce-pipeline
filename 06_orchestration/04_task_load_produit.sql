USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE TASK task_load_produit
  WAREHOUSE = demo_wh
  AFTER task_master_commerce
AS
  COPY INTO TB_PRODUIT
  FROM @stage_produit
  FILE_FORMAT = ff_csv_pipe
  FORCE = FALSE;  -- Ne recharge pas les fichiers déjà chargés