-- Create Pipe
CREATE OR REPLACE PIPE salestable
  AUTO_INGEST = TRUE
  AS
    COPY INTO TRANSACTIONS_BRONZE(TransactionID, TransactionDate, CustomerID, ProductID, Quantity, UnitPrice, DiscountApplied, PaymentMethod, StoreID, SalesPersonID)
    FROM (
      SELECT $1, $2, $3, $4, $5, $6, $7, $9, $10, $11
      FROM @my_s3_stage/sales/
    )
    FILE_FORMAT = (TYPE = CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1);
-- Here I am only selecting some columns from the source file hence defining the location of the columns in the file while loading.