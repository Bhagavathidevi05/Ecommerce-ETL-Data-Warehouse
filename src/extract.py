from pyspark.sql import SparkSession

# Create Spark Session
spark = SparkSession.builder \
    .appName("Ecommerce ETL Project") \
    .master("local[*]") \
    .getOrCreate()

# Read Orders Dataset
orders = spark.read.csv(
    "data/raw/olist_orders_dataset.csv",
    header=True,
    inferSchema=True
)

print("\n===== Schema =====")
orders.printSchema()

print("\n===== First 5 Rows =====")
orders.show(5, truncate=False)

print(f"\nTotal Orders: {orders.count()}")

spark.stop()