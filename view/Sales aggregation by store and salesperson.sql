CREATE OR REPLACE MATERIALIZED VIEW MV_SALES_AGG_BY_STORE
AS
SELECT
    TransactionDate,
    StoreID,
    SalesPersonID,
    COUNT(TransactionID) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity,
    SUM(TOTALAMOUNT) AS Total_Revenue,
    AVG(DiscountApplied) AS Avg_Discount,
    SUM(HighValueSale) AS HighValue_Sales
FROM TESTDATA.PUBLIC.TRANSACTIONS_SILVER
GROUP BY TransactionDate, StoreID, SalesPersonID;