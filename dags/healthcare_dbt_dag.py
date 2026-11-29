from datetime import datetime

from airflow import DAG
from airflow.models import Variable
from airflow.operators.bash import BashOperator

DBT_PROJECT_DIR = Variable.get("DBT_PROJECT_DIR")

with DAG(
    dag_id="healthcare_dbt_snowflake_pipeline",
    description="Orchestrate healthcare ELT using dbt and Snowflake",
    start_date=datetime(2026, 1, 1),
    schedule="@daily",
    catchup=False,
    tags=["dbt", "snowflake", "healthcare"],
) as dag:
    seed = BashOperator(
        task_id="load_seed_data",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt seed --full-refresh",
    )
    run_models = BashOperator(
        task_id="run_dbt_models",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt run",
    )
    test_models = BashOperator(
        task_id="test_dbt_models",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt test",
    )
    snapshot = BashOperator(
        task_id="capture_patient_history",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt snapshot",
    )
    seed >> run_models >> test_models >> snapshot
