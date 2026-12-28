import pendulum

from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator
from airflow.providers.standard.operators.empty import EmptyOperator


DBT = "docker exec dbt dbt"


with DAG(
    dag_id="cityride_daily",
    start_date=pendulum.datetime(2026, 1, 1, tz="UTC"),
    schedule="@daily",
    catchup=False,
    max_active_runs=1,
    tags=["dbt", "cityride", "dwh"],
) as dag:

    # Загрузка данных в raw-слой
    load_raw = EmptyOperator(task_id="load_raw")

    # Сохранение истории изменений клиентов (SCD Type 2)
    dbt_snapshot = BashOperator(
        task_id="dbt_snapshot",
        bash_command=DBT + " snapshot",
    )

    # Построение staging-слоя
    dbt_staging = BashOperator(
        task_id="dbt_staging",
        bash_command=DBT + " run --select staging",
    )

    # Тестирование staging-слоя
    dbt_test_staging = BashOperator(
        task_id="dbt_test_staging",
        bash_command=DBT + " test --select staging",
    )

    # Инкрементальное обновление таблицы фактов
    dbt_facts = BashOperator(
        task_id="dbt_facts",
        bash_command=DBT + " run --select facts",
    )

    # Построение измерений и витрин
    dbt_marts = BashOperator(
        task_id="dbt_marts",
        bash_command=DBT + " run --select marts",
    )

    # Тестирование фактов и витрин
    dbt_test_marts = BashOperator(
        task_id="dbt_test_marts",
        bash_command=DBT + " test --select facts marts",
    )

    
    load_raw >> dbt_snapshot >> dbt_staging >> dbt_test_staging >> dbt_facts >> dbt_marts >> dbt_test_marts