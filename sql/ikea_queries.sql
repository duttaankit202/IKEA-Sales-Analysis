CREATE DATABASE EcommerceCustomerAnalytics;
SELECT COUNT(*) AS ROWS_2009_2010 FROM dbo.[Year 2009-2010]
SELECT COUNT(*) AS ROWS_2010_2011 FROM dbo.[Year 2010-2011]

--COMBINING SHEETS AND CONVERTING DATA TYPES

SELECT Invoice , StockCode , Description, Quantity , 
COALESCE
( TRY_CONVERT(datetime2, InvoiceDate,120),
TRY_CONVERT(datetime2, InvoiceDate,105)
) AS InvoiceDate , 
TRY_CONVERT(decimal(10,2),Price) AS Price,
Customer_ID , Country , '2009-2010' AS SourceSheet
INTO dbo.RetailCombined
FROM dbo.[Year 2009-2010]

UNION ALL

SELECT Invoice , StockCode , Description, Quantity , 
COALESCE
( TRY_CONVERT(datetime2, InvoiceDate,120),
TRY_CONVERT(datetime2, InvoiceDate,105)
) AS InvoiceDate , 
TRY_CONVERT(decimal(10,2),Price) AS Price,
Customer_ID , Country , '2010-2011' AS SourceSheet
FROM dbo.[Year 2010-2011]


--CONFIRMING THE CONVERSION WORKED PROPERLY

SELECT COUNT(*) AS ROWS_ALL FROM dbo.RetailCombined;
SELECT COUNT(*) AS FAILED_DATES FROM dbo.RetailCombined WHERE InvoiceDate IS NULL;
SELECT COUNT(*) AS FAILED_PRICES FROM dbo.RetailCombined WHERE Price IS NULL;


--DATA EXPLORATION
--CHECK 1: MISSING CUSTOMER ID

SELECT COUNT(*) AS MISSING_CUSTOMERID 
FROM dbo.RetailCombined WHERE Customer_ID IS NULL;

--CHECK 2: NEGATIVE OR ZERO QUANTITY

SELECT COUNT(*) AS NEGATIVE_OR_ZERO_QUANTITY 
FROM dbo.RetailCombined WHERE Quantity <=0 ;

--CHECK 3: MISSING DESCRIPTION

SELECT COUNT(*) AS MISSING_DESCRIPTION 
FROM dbo.RetailCombined WHERE Description IS NULL;

--CHECK 4: EXACT DUPLICATE ROWS

SELECT Invoice , StockCode , Description , Quantity , InvoiceDate , Price , Customer_ID , Country , 
COUNT(*) AS ExactDupeCount
FROM dbo.RetailCombined
GROUP BY Invoice , StockCode , Description , Quantity , InvoiceDate , Price , Customer_ID , Country
HAVING COUNT(*)>1;


--DEDUPLICATING AND GETTING FINAL TABLE

WITH deduped AS (
SELECT * , ROW_NUMBER() OVER (
PARTITION BY Invoice , StockCode , Description , Quantity , InvoiceDate , Price , Customer_ID , Country
ORDER BY (SELECT NULL)
)AS RowNum
FROM dbo.RetailCombined)
SELECT Invoice , StockCode , Description , Quantity , InvoiceDate , Price , Customer_ID , Country, SourceSheet
INTO dbo.RetailCleaned
FROM deduped
WHERE RowNum = 1;


SELECT * FROM dbo.RetailCleaned;