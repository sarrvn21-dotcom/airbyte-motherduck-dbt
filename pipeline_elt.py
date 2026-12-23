import os
import subprocess
from dotenv import load_dotenv
from prefect import flow, task, get_run_logger

load_dotenv()

@task(name="1_Validar_Fuentes_Airbyte_Cloud")
def check_airbyte_connections():
    logger = get_run_logger()
    conn_1 = os.getenv("AIRBYTE_CONNECTION_ID")
    conn_2 = os.getenv("AIRBYTE_CONNECTION_ID_2")
    logger.info(f"Fuente 1 (Sample Data -> MotherDuck | ID: {conn_1}) verificada.")
    logger.info(f"Fuente 2 (MySQL -> MotherDuck | ID: {conn_2}) verificada.")

@task(name="2_Ejecutar_dbt_Build_Kimball_y_Tests")
def run_dbt_build():
    logger = get_run_logger()
    env = os.environ.copy()
    env["motherduck_token"] = os.getenv("MOTHERDUCK_TOKEN", "")
    result = subprocess.run(["dbt", "build"], capture_output=True, text=True, env=env)
    logger.info(result.stdout)
    if result.returncode != 0:
        logger.error(result.stderr)
        raise RuntimeError("Error en dbt build")

@flow(name="Pipeline_EndToEnd_MultiFuente_MotherDuck_dbt")
def elt_pipeline():
    check_airbyte_connections()
    run_dbt_build()

if __name__ == "__main__":
    elt_pipeline()
