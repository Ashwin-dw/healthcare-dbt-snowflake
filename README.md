# Healthcare Data Engineering Project
A portfolio ELT project using synthetic patient, provider and insurance-claim data.
It demonstrates dbt seeds, staging/intermediate/mart models, incremental loading,
data tests, snapshots and an optional Airflow DAG. It is not connected to any real
healthcare company or patient system. Never commit real patient data or credentials.

## Architecture

This project follows a layered ELT architecture using Snowflake and dbt.

- **Source Layer:** Synthetic patient, provider and insurance claim data.
- **Raw Layer:** Loads source data into Snowflake raw tables using dbt seeds.
- **Staging Layer:** Cleans and standardizes source data.
- **Intermediate Layer:** Joins patient, provider and claim information.
- **Mart Layer:** Creates patient and provider dimensions and an incremental claims fact table.
- **Snapshot Layer:** Tracks historical changes in patient attributes using dbt snapshots.
- **Orchestration:** Airflow DAG optionally orchestrates dbt seed, run, test and snapshot operations.

## Prerequisites
- Python 3.10–3.12
- Snowflake account, warehouse, database and a role with schema/table/view privileges
- dbt-snowflake
- Airflow is optional and should be installed in a separate compatible environment

## Setup (Windows PowerShell)
```powershell
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
dbt --version
```

Copy `profiles.yml.example` to `%USERPROFILE%\.dbt\profiles.yml`.
Set credentials as environment variables:
```powershell
$env:SNOWFLAKE_ACCOUNT="your_account_identifier"
$env:SNOWFLAKE_USER="your_username"
$env:SNOWFLAKE_PASSWORD="your_password"
$env:SNOWFLAKE_ROLE="your_role"
$env:SNOWFLAKE_WAREHOUSE="your_warehouse"
```
Create database `HEALTHCARE_DW` or change the profile. Never put credentials in GitHub.

## Run (from the folder containing dbt_project.yml)
```bash
dbt debug
dbt seed --full-refresh
dbt run
dbt test
dbt snapshot
```
Then explore:
```bash
dbt docs generate
dbt docs serve
```

## Main models
- `stg_patients`, `stg_providers`, `stg_claims`: standardize source columns.
- `int_claims_enriched`: join claims to patient and provider details.
- `dim_patients`, `dim_providers`: one row per business key.
- `fact_claims`: incremental claim fact model, unique key `claim_id`.
- `patients_snapshot`: check-strategy history of patient attribute changes.

dbt appends custom schema names to the target schema by default. With target schema
`DBT_DEV`, custom schemas typically become `DBT_DEV_RAW`, `DBT_DEV_STG`,
`DBT_DEV_INT`, `DBT_DEV_MART`, and `DBT_DEV_SNAPSHOTS`.

## Business rules
- Business keys: patient_id, provider_id, claim_id.
- Claim rows must resolve to a patient and provider.
- Claim status is uppercased and amount is cast to NUMBER(12,2).
- The fact table processes rows whose `claim_updated_at` is greater than the
  maximum timestamp already loaded.
- The patient snapshot tracks changes to selected patient attributes.

For production use, add explicit handling for late-arriving updates, deletes,
replayed files, watermark management, schema evolution and operational alerting.

## Snowflake validation
Adjust schema names if your profile differs:
```sql
select count(*) from HEALTHCARE_DW.DBT_DEV_RAW.RAW_PATIENTS;
select count(*) from HEALTHCARE_DW.DBT_DEV_MART.FACT_CLAIMS;

select claim_status, count(*) as claim_count, sum(claim_amount) as total_amount
from HEALTHCARE_DW.DBT_DEV_MART.FACT_CLAIMS
group by claim_status order by claim_status;
```

## Airflow (optional)
`airflow/dags/healthcare_dbt_dag.py` runs seed → run → test → snapshot.
Set Airflow Variable `DBT_PROJECT_DIR` to the absolute project directory.
The Airflow worker needs dbt-snowflake installed and Snowflake environment
variables configured. Follow the official Airflow installation guide for a
Python version supported by your chosen Airflow release.


"I built a healthcare ELT portfolio pipeline using dbt and Snowflake. I loaded
synthetic patient, provider and claim data, standardized it in staging models,
joined it in an intermediate model, and built patient/provider dimensions and
an incremental claims fact table. I added dbt data-quality tests and a patient
snapshot to demonstrate historical tracking. Airflow orchestrates the dbt steps."
