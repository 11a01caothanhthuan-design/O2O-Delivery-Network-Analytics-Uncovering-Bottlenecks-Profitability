/******************************************************************************
Project : Delivery Center Analysis
File    : 01_create_database.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Create the DeliveryCenter database and initialize all required schemas.

Schemas
------------------------------------------------------------------------------
- raw   : Store original data imported directly from CSV files.
- clean : Store cleaned and standardized data for business analysis.

WARNING
------------------------------------------------------------------------------
⚠ THIS SCRIPT IS DESTRUCTIVE.

Running this script will:

1. DROP the entire database [DeliveryCenter] if it already exists.
2. DELETE ALL TABLES.
3. DELETE ALL DATA.
4. DELETE ALL SCHEMAS.
5. CREATE a brand-new empty database.

Use this script ONLY when:
- Starting the project for the first time.
- Rebuilding the database from scratch.
- Working in a Development / Learning environment.

DO NOT run this script on a production database.
******************************************************************************/

USE master;
GO

/*==============================================================
    DROP DATABASE IF EXISTS
==============================================================*/
IF DB_ID('DeliveryCenter') IS NOT NULL
BEGIN
    ALTER DATABASE DeliveryCenter
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE DeliveryCenter;
END
GO

/*==============================================================
    CREATE DATABASE
==============================================================*/
CREATE DATABASE DeliveryCenter;
GO

/*==============================================================
    USE DATABASE
==============================================================*/
USE DeliveryCenter;
GO

/*==============================================================
    CREATE SCHEMAS
==============================================================*/

-- Store original imported data (never modify)
CREATE SCHEMA raw;
GO

-- Store cleaned data for analysis
CREATE SCHEMA clean;
GO

/*==============================================================
    VERIFY SCHEMAS
==============================================================*/
SELECT
    name AS schema_name
FROM sys.schemas
WHERE name IN ('raw', 'clean');
GO

PRINT '==========================================================';
PRINT 'Database DeliveryCenter has been created successfully.';
PRINT 'Schemas created: raw, clean';
PRINT '==========================================================';
GO