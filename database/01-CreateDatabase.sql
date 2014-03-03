/*
 * HR Analytics Data Warehouse
 * Project #34 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'HR_DW')
BEGIN
    ALTER DATABASE HR_DW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE HR_DW;
END
GO

CREATE DATABASE HR_DW
ON PRIMARY
(
    NAME = 'HR_DW_Data',
    FILENAME = 'C:\SQLData\HR_DW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'HR_DW_Log',
    FILENAME = 'C:\SQLData\HR_DW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE HR_DW SET RECOVERY SIMPLE;
ALTER DATABASE HR_DW SET AUTO_UPDATE_STATISTICS ON;
GO

USE HR_DW;
GO

PRINT 'Database HR_DW created successfully';
PRINT 'Project: HR Analytics Data Warehouse';
PRINT 'Description: Workforce and payroll analytics provision';
GO
