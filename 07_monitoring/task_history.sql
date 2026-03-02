-- ========================================
-- MONITORING : Historique d'exécution
-- ========================================

USE DATABASE commerce_db;
USE SCHEMA raw;

-- Dernières 24 heures
SELECT 
    name,
    state,
    scheduled_time,
    completed_time,
    TIMESTAMPDIFF(second, scheduled_time, completed_time) as duree_sec,
    error_code,
    error_message
FROM TABLE(INFORMATION_SCHEMA.TASK_HISTORY(
    SCHEDULED_TIME_RANGE_START => DATEADD('hour', -24, CURRENT_TIMESTAMP())
))
ORDER BY scheduled_time DESC;