-- ========================================
-- MONITORING : État des tasks
-- ========================================

USE DATABASE commerce_db;
USE SCHEMA raw;

-- Vue simple
SHOW TASKS;

-- Vue détaillée avec dépendances
SELECT 
    name,
    state,
    schedule,
    warehouse,
    predecessors,
    created_on
FROM TABLE(INFORMATION_SCHEMA.TASK_DEPENDENTS(
    TASK_NAME => 'COMMERCE_DB.RAW.TASK_MASTER_COMMERCE',
    RECURSIVE => TRUE
))
ORDER BY name;