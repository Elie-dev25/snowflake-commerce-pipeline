-- ========================================
-- TEST : Exécuter manuellement le pipeline
-- ========================================

USE DATABASE commerce_db;
USE SCHEMA raw;

-- Lancer le master (lance toute la chaîne)
EXECUTE TASK task_master_commerce;

-- Attendre 2-3 minutes puis vérifier
SELECT 'Pipeline lancé - Attendre 2-3 minutes' as message;

-- Puis vérifier avec task_history.sql