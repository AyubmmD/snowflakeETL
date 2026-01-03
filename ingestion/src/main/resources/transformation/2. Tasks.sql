CREATE OR REPLACE TASK transactions_bronze_to_silver
WAREHOUSE = COMPUTE_WH
SCHEDULE = '5 MINUTE'
WHEN SYSTEM$STREAM_HAS_DATA('transaction_bronze_stream')
AS
CALL TESTDATA.PUBLIC.BRONZETOSILVERPROCEDURE();  --- The procedure is created in next step

ALTER TASK transactions_bronze_to_silver RESUME;

The task runs every 5 minuts and if the Stream transaction_bronze_stream has any data.