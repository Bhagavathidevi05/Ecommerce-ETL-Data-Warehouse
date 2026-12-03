from pyspark.sql import SparkSession
from config.config import APP_NAME

def create_spark_session():
    spark = (
        SparkSession.builder
        .appName(APP_NAME)
        .master("local[*]")
        .getOrCreate()
    )
    return spark