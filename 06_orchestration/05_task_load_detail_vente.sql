
USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE TASK task_load_detail_vente
  WAREHOUSE = demo_wh
  AFTER task_master_commerce
AS
  COPY INTO TB_DETAIL_VENTE
  FROM @stage_detail_vente
  FILE_FORMAT = ff_csv_pipe
  FORCE = FALSE;  -- Ne recharge pas les fichiers déjà chargés