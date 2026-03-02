-- ========================================
-- TASK MASTER : Orchestrateur principal
-- ========================================
-- Description : Task root unique avec SCHEDULE
-- Ordre : 8.0
-- Fréquence : Toutes les heures

USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE TASK task_master_commerce
  WAREHOUSE = demo_wh
  SCHEDULE = '60 MINUTE'
  COMMENT = 'Task master - Lance le pipeline toutes les heures'
AS
  SELECT 
    CURRENT_TIMESTAMP() as execution_time,
    'Pipeline commerce démarré' as status;

-- Note : Ne pas RESUME maintenant, attendre la fin de toutes les créations