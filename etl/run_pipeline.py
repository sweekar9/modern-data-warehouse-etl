import os
import subprocess


def run_command(command):
    print(f"\nRunning: {command}")
    result = subprocess.run(command, shell=True)

    if result.returncode != 0:
        raise Exception(f"Command failed: {command}")


def run_sql_file(file_path):
    command = f"psql retail_dw -f {file_path}"
    run_command(command)


print("Starting ETL pipeline...")

run_command("python etl/load/load_bronze.py")

run_sql_file("sql/silver/03_load_silver_tables.sql")
run_sql_file("sql/gold/03_load_gold_tables.sql")
run_sql_file("tests/01_data_quality_checks.sql")

print("\nETL pipeline completed successfully.")