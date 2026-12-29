----------------------------------------------------------
-- Purpose of this script is to create database and schemas 
----------------------------------------------------------
USE master;
GO

--Drop and Recreate the 'DataWarehouse' Project
IF EXISTS (SELECT 1 FROM sys.database WHERE name = 'DataWarehouse')
BEGIN
 ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
 DROP DATABASE DataWarehouse;
END;
GO

--Create the 'DataWarehouse' DATABASE
CREATE DATABASE DataWarehouse;
USE DataWarehouse;
GO

--Create SCHEMAS
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
