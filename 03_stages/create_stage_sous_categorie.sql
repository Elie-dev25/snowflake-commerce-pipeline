USE ROLE ACCOUNTADMIN;

USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE STAGE stage_sous_categorie
  STORAGE_INTEGRATION = s3_integration
  URL = 's3://elie-first-pipeline/data/Commerce/sous_categorie/'
 FILE_FORMAT = ff_csv_pipe;

LIST @stage_sous_categorie;