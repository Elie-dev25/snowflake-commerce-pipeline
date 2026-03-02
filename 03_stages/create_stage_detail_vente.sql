USE ROLE ACCOUNTADMIN;

USE DATABASE commerce_db;
USE SCHEMA raw;

CREATE OR REPLACE STAGE stage_detail_vente
  STORAGE_INTEGRATION = s3_integration
  URL = 's3://elie-first-pipeline/data/Commerce/detail_vente/'
  FILE_FORMAT = ff_csv_pipe;

LIST @stage_detail_vente;