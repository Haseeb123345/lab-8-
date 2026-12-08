-- ==============================================================
-- BMS_DB Database & products Table Setup Script
-- Lab8_repo_design_SMT - Product Management System
-- ==============================================================

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'BMS_DB')
BEGIN
    CREATE DATABASE BMS_DB;
END
GO

USE BMS_DB;
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'products')
BEGIN
    CREATE TABLE dbo.products (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Title VARCHAR(50) NOT NULL,
        [description] VARCHAR(50) NOT NULL,
        [image] VARCHAR(255) NOT NULL,
        price INT NOT NULL,
        quantity INT NOT NULL,
        [status] VARCHAR(10) NOT NULL DEFAULT 'A'
    );
END
GO

IF (SELECT COUNT(*) FROM dbo.products) = 0
BEGIN
    INSERT INTO dbo.products (Title, [description], [image], price, quantity, [status])
    VALUES 
    ('Wireless Mouse', 'Ergonomic optical mouse with USB receiver', 'images/products/647abcd213084dd9882703448d7338ac.webp', 25, 50, 'A'),
    ('Mechanical Keyboard', 'RGB backlit mechanical gaming keyboard', 'images/products/e626483d540c442e9d6d92590a0cf1f2.webp', 85, 30, 'A');
END
GO
