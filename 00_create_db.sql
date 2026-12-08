-- CLAIMS_DB (SQL Server). Run in SSMS in this order: 00_create_db.sql, tables/*.sql, procs/*.sql, seed.sql
IF DB_ID('CLAIMS_DB') IS NULL CREATE DATABASE CLAIMS_DB;
GO
