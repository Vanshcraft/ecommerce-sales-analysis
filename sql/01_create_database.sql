-- create database --
CREATE DATABASE ecommerce_project;
GO
USE ecommerce_project;
GO

--create table --
CREATE TABLE ecommerce_sales (
  Order_ID VARCHAR(20) PRIMARY KEY,
  Order_Date DATE,
  Customer_ID VARCHAR(20),
  Product_Category VARCHAR(50),
  Product_Name VARCHAR(50),
  State VARCHAR(50),
  City VARCHAR(50),
  Payment_Mode VARCHAR(30), 
  Quantity INT,
  Sales_Amount DECIMAL(12,2),
  Discount DECIMAL(4,2),
  Profit DECIMAL(12,2),
  Year INT, Month_No INT, Year_Month VARCHAR(7)
 );
GO   
   