-- ========================================
-- ACTIVATION : Démarrer toutes les tasks
-- ========================================
-- Description : Active le pipeline complet
-- Ordre : 8.8
-- IMPORTANT : Activer de la fin vers le début

USE DATABASE commerce_db;
USE SCHEMA raw;

-- Niveau 5 (fin)
ALTER TASK task_load_detail_vente RESUME;

-- Niveau 4
ALTER TASK task_load_vente RESUME;

-- Niveau 3
ALTER TASK task_load_produit RESUME;

-- Niveau 2
ALTER TASK task_load_client RESUME;
ALTER TASK task_load_sous_categorie RESUME;

-- Niveau 1
ALTER TASK task_load_type_client RESUME;
ALTER TASK task_load_categorie RESUME;

-- Master (en dernier !)
ALTER TASK task_master_commerce RESUME;

-- Vérifier
SHOW TASKS;

SELECT 
    'Pipeline activé - Prochaine exécution dans max 60 minutes' as status;