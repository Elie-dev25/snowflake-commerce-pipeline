-- Se connecter avec le bon rôle
USE ROLE ACCOUNTADMIN;

USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE STAGE stage_categorie
  STORAGE_INTEGRATION = s3_integration
  URL = 's3://elie-first-pipeline/data/Commerce/categorie/'
  FILE_FORMAT = ff_csv_pipe;

-- Tester
LIST @stage_categorie;