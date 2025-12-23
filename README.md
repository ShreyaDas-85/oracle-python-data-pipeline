# Data Engineering Proof of Concept (PoC)
### Automated Daily Sales Pipeline

## 📌 Project Overview
This project demonstrates an end-to-end data pipeline that automates the extraction, transformation, and reporting of sales data. It bridges a legacy **Oracle Database** environment with modern **Python** data processing, orchestrated via **Unix Shell scripting**.

## 🛠️ Technology Stack
* **Database:** Oracle XE (SQL & PL/SQL)
* **Language:** Python 3.x (Pandas, oracledb)
* **Orchestration:** Unix Bash Scripting
* **Version Control:** Git

## 🏗️ Architecture
1.  **Database Layer:** A Star Schema design (`fact_sales`, `dim_products`, `dim_stores`).
2.  **Logic Layer:** A PL/SQL Stored Procedure (`sp_generate_daily_report`) that handles data aggregation within the DB for maximum performance.
3.  **Extraction Layer:** A Python script that connects to Oracle, triggers the procedure, and extracts the result set.
4.  **Presentation Layer:** Automated generation of a formatted Excel report.
5.  **Automation Layer:** A Unix Shell script (`run_pipeline.sh`) that manages the environment, executes the flow, and logs success/failure.



## 🚀 How to Run
1.  **Database Setup:** Run the SQL scripts in the `/sql` folder to create tables and the stored procedure.
2.  **Configure Connection:** Update the `conn_params` in `db_export.py` with your local credentials.
3.  **Execute via Unix/Git Bash:**
    ```bash
    chmod +x run_pipeline.sh
    ./run_pipeline.sh
    ```

## 📊 Sample Output
Upon successful execution, the system generates:
* `execution_log.txt`: A detailed log of the run.
* `Daily_Sales_Report_YYYYMMDD.xlsx`: The final business report.

## 🧠 Key Learnings
* Handling **Oracle Multitenant** architecture (CDB vs PDB).
* Implementing **Star Schema** database design.
* Automating workflows using **Unix Shell** error handling.