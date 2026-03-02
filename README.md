# Snowflake Commerce Pipeline

**Automated ELT Pipeline from AWS S3 to Snowflake**

## 📊 Project Overview

End-to-end data pipeline that automatically loads e-commerce data from AWS S3 into Snowflake Data Warehouse using orchestrated tasks.

## 🏗️ Architecture
```
AWS S3 → Storage Integration → Snowflake Stages → Tasks → Tables
```

## 🛠️ Technologies

- **Cloud Platform:** AWS S3, IAM
- **Data Warehouse:** Snowflake
- **Languages:** SQL
- **Orchestration:** Snowflake Tasks
- **Security:** IAM Roles, Storage Integration

## 📂 Project Structure
```
pipeline_commerce/
├── 00_setup/              # Database & Warehouse setup
├── 01_integrations_security/  # AWS S3 integration
├── 02_file_formats/       # CSV configuration
├── 03_stages/             # S3 connection points
├── 04_tables/             # Relational schema (7 tables)
├── 05_initial_load/       # Manual initial load
├── 06_orchestration/      # Automated tasks
├── 07_monitoring/         # Pipeline monitoring
└── 99_tests_debug/        # Testing & validation
```

## 🔄 Data Model

7 interconnected tables with referential integrity:
- TB_CATEGORIE
- TB_SOUS_CATEGORIE
- TB_PRODUIT
- TB_TYPE_CLIENT
- TB_CLIENT
- TB_VENTE
- TB_DETAIL_VENTE

## 🚀 Features

✅ Automated hourly data loading  
✅ Task orchestration with dependencies  
✅ IAM Role security (no hardcoded credentials)  
✅ Error handling and monitoring  
✅ Idempotent loads (no duplicates)  
✅ Modular and maintainable code structure  

## 📈 Pipeline Flow
```
1. Task Master triggers (every 60 minutes)
2. Parallel load: Categorie & Type_Client
3. Sequential load: Sous_Categorie & Client
4. Sequential load: Produit
5. Sequential load: Vente
6. Final load: Detail_Vente
Total duration: ~3-4 minutes
```

## 🏃 Quick Start

### Prerequisites
- Snowflake account
- AWS account with S3 bucket
- IAM Role configured

### Execution Order
```bash
# 1. Setup
Execute files in 00_setup/

# 2. Security
Execute 01_integrations_security/storage_integration_s3.sql

# 3. Configuration
Execute 02_file_formats/file_format_csv_pipe.sql

# 4. Stages
Execute all files in 03_stages/

# 5. Tables
Execute all files in 04_tables/

# 6. Initial Load
Execute files in 05_initial_load/ (in order)

# 7. Orchestration
Execute all files in 06_orchestration/ (in order)

# 8. Activate
Execute 06_orchestration/08_resume_tasks.sql
```

## 📊 Monitoring
```sql
-- Check task status
source 07_monitoring/show_tasks.sql

-- View execution history
source 07_monitoring/task_history.sql

-- Validate data loads
source 99_tests_debug/check_row_counts.sql
```

## 🔐 Security

- IAM Role-based authentication
- No credentials in code
- Temporary tokens auto-renewed
- Principle of least privilege

## 📝 Learning Outcomes

- ELT pipeline design
- Snowflake Tasks orchestration
- AWS S3 integration
- IAM security best practices
- SQL DDL & DML
- Data modeling with foreign keys
- Pipeline monitoring & debugging

## 👤 Author

**Elie** - Data Engineering Student  
[LinkedIn](https://www.linkedin.com/in/elie-njine-736b04274) | [Email](mailto:elienjinedev@gmail.com)

## 📄 License

This project is part of my learning projects in data engineering.