-- ========================================
-- DÉSACTIVATION : Arrêter toutes les tasks
-- ========================================
-- Description : Suspend le pipeline complet
-- Ordre : N/A (à utiliser si besoin)

USE DATABASE commerce_db;
USE SCHEMA raw;

-- Master d'abord (arrête le déclenchement)
ALTER TASK task_master_commerce SUSPEND;

-- Puis les autres (ordre pas important pour suspension)
ALTER TASK task_load_categorie SUSPEND;
ALTER TASK task_load_type_client SUSPEND;
ALTER TASK task_load_sous_categorie SUSPEND;
ALTER TASK task_load_client SUSPEND;
ALTER TASK task_load_produit SUSPEND;
ALTER TASK task_load_vente SUSPEND;
ALTER TASK task_load_detail_vente SUSPEND;

SHOW TASKS;

SELECT 'Pipeline suspendu' as status;