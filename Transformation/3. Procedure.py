import snowflake.snowpark as snowpark
from snowflake.snowpark import Session
from snowflake.snowpark.functions import col, when, lit, round
def main(session: Session) -> str:
    # Read from stream
    bronze_stream_df = session.table("TESTDATA.PUBLIC.transaction_bronze_stream")
if bronze_stream_df.count() == 0:
        return "No new rows to process"
# Transformations
    silver_df = (
        bronze_stream_df
        .with_column("TOTALAMOUNT", round(col("Quantity") * col("UnitPrice") * (1 - col("DiscountApplied")), 2))
        .with_column("HighValueSale", when(col("TOTALAMOUNT") > 1000, lit(1)).otherwise(lit(0)))
    ).drop("METADATA$ACTION", "METADATA$ISUPDATE", "METADATA$ROW_ID")
    # Append into Silver table
    silver_df.write.mode("append").save_as_table("TESTDATA.PUBLIC.TRANSACTIONS_SILVER")
    return f"Processed {silver_df.count()} new rows into SILVER_SALES"