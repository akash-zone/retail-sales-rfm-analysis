USE RetailDB
GO 

-- Creating the table with appropriate datatype 
CREATE TABLE dbo.sales_clean(
      Invoice     NVARCHAR(20) NOT NULL,
      StockCode   NVARCHAR(20) NOT NULL,
      Description NVARCHAR(255) NULL,
      Quantity    INT NOT NULL,
      InvoiceDate DATETIME2(0) NOT NULL,
      Price       DECIMAL(10,2) NOT NULL,
      CustomerID  INT NULL,
      Country     NVARCHAR(50) NOT NULL,
      Revenue     DECIMAL(12,2) NOT NULL
      );
GO

-- Checking if the table exist and see the columns 
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'sales_clean';