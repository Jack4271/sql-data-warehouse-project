/* 
============================================
           Data Warehouse Project
    Create Data warehouse schema & database
============================================
Script Purpose:
    This script creates a new database named 'Data Warehouse' after cheking if it already exists.
    If the database exists, it will drop and created. Additionally, the  script sets up three schemas
    within the database: (bonze), (silver), (gold).

WARNING: 
    Running this script will drop the entire 'DataWarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script
*/

USE master;
GO

-- Drop and recreate thye 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Create DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create DataWarehouse Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
