This is a project for a simple ETL in snowflake reading from s3.

1. Ingest  : contains commands for creating the storage integration , stage and Snowpipe to load the data from s3 to snowflake bronze tables.
2. transform : Transforms the bronze layer table and creates silver tables. I used tasks over streams to process only the new data coming in to the bronze table. The tasks internally calls snowflake procedures written in snowpark. 
3. Model : contains the table definations.
4. View : Contains the materialized views to query the silver tables . Materialzed view are auto refreshed once new data loads into silver table.

