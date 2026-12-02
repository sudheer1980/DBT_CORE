
import pandas as pd

def model(dbt, session):

    dbt.config(
        materialized="table",
        packages=[
            "pandas",
            "pyarrow",
            "snowflake-snowpark-python"
        ],
        python_version="3.12"
    )

    df = dbt.ref("Stg_BTC_Incremtnal_Merge").to_pandas()

    return df