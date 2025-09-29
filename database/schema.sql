-- MySQL schema for sample product database
-- Equivalent to AdventureWorks SalesLT.Product table

CREATE DATABASE IF NOT EXISTS SalesLT;
USE SalesLT;

-- Create Product table
CREATE TABLE IF NOT EXISTS Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    ProductNumber VARCHAR(25) NOT NULL UNIQUE,
    Color VARCHAR(15) NULL,
    StandardCost DECIMAL(19,4) NOT NULL,
    ListPrice DECIMAL(19,4) NOT NULL,
    Size VARCHAR(5) NULL,
    Weight DECIMAL(8,2) NULL,
    ProductCategoryID INT NULL,
    ProductModelID INT NULL,
    SellStartDate DATETIME NOT NULL,
    SellEndDate DATETIME NULL,
    DiscontinuedDate DATETIME NULL,
    ThumbNailPhoto LONGBLOB NULL,
    ThumbnailPhotoFileName VARCHAR(50) NULL,
    ModifiedDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Create ProductCategory table
CREATE TABLE IF NOT EXISTS ProductCategory (
    ProductCategoryID INT AUTO_INCREMENT PRIMARY KEY,
    ParentProductCategoryID INT NULL,
    Name VARCHAR(50) NOT NULL,
    ModifiedDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Create ProductModel table
CREATE TABLE IF NOT EXISTS ProductModel (
    ProductModelID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    CatalogDescription TEXT NULL,
    ModifiedDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Add foreign key constraints
ALTER TABLE Product
ADD CONSTRAINT FK_Product_ProductCategory
FOREIGN KEY (ProductCategoryID) REFERENCES ProductCategory(ProductCategoryID);

ALTER TABLE Product
ADD CONSTRAINT FK_Product_ProductModel
FOREIGN KEY (ProductModelID) REFERENCES ProductModel(ProductModelID);

ALTER TABLE ProductCategory
ADD CONSTRAINT FK_ProductCategory_ProductCategory
FOREIGN KEY (ParentProductCategoryID) REFERENCES ProductCategory(ProductCategoryID);