-- Se connecter avec le bon rôle
USE ROLE ACCOUNTADMIN;

-- Créer la database
CREATE DATABASE IF NOT EXISTS commerce_db;

-- Créer le schéma
CREATE SCHEMA IF NOT EXISTS commerce_db.raw;

-- Utiliser la database et le schéma
USE DATABASE commerce_db;
USE SCHEMA raw;

-- Utiliser le warehouse (celui qu'on a créé avant)
USE WAREHOUSE demo_wh;

-- Vérifier
SELECT CURRENT_DATABASE(), CURRENT_SCHEMA(), CURRENT_WAREHOUSE();
