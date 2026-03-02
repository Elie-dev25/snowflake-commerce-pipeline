USE ROLE ACCOUNTADMIN;

USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE STAGE stage_vente
  STORAGE_INTEGRATION = s3_integration
  URL = 's3://elie-first-pipeline/data/Commerce/vente/'
 FILE_FORMAT = ff_csv_pipe;

LIST @stage_vente;