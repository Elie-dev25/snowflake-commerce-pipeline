-- ========================================
-- MONITORING : Visualiser le graphe
-- ========================================

USE DATABASE commerce_db;
USE SCHEMA raw;

-- Graphe complet de dépendances
SELECT 
    name,
    state,
    CASE 
        WHEN state = 'started' THEN '✅'
        WHEN state = 'suspended' THEN '⏸️'
        ELSE '❌'
    END as statut,
    schedule,
    predecessors
FROM TABLE(INFORMATION_SCHEMA.TASK_DEPENDENTS(
    TASK_NAME => 'COMMERCE_DB.RAW.TASK_MASTER_COMMERCE',
    RECURSIVE => TRUE
))
ORDER BY 
    CASE 
        WHEN name = 'TASK_MASTER_COMMERCE' THEN 1
        WHEN predecessors = '["TASK_MASTER_COMMERCE"]' THEN 2
        ELSE 3
    END;