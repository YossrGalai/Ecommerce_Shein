--creation des BDDs
CREATE DATABASE Ecommerce_Stg;
CREATE DATABASE Ecommerce_DW;

--creation de staiging:

--src JSON:
CREATE TABLE Ecommerce_Stg.dbo.Stg_SheinInfos (
    product_id NVARCHAR(50),
    name NVARCHAR(255),
    category NVARCHAR(100),
    size NVARCHAR(50),
    color NVARCHAR(50),
    price_current FLOAT,
    price_original FLOAT,
    currency NVARCHAR(10),
    discount_percent INT,
    image_urls NVARCHAR(MAX),
    stock_quantity INT,
    stock_reserved INT,
    rating FLOAT,
    reviews_count INT,
    supplier_id NVARCHAR(50),
    supplier_name NVARCHAR(255),
    supplier_country NVARCHAR(100),
    supplier_email NVARCHAR(255),
    weight_kg FLOAT,
    warehouse_location NVARCHAR(100),
    shipping_options NVARCHAR(255),
    created_at DATE,
    last_update DATE,
    promo_code NVARCHAR(50),
    promo_discount INT,
    promo_valid_until DATE
);


--src CSV:
CREATE TABLE Ecommerce_Stg.dbo.Stg_SheinCSV (
    url NVARCHAR(500),
    name NVARCHAR(255),
    sku NVARCHAR(100),
    price FLOAT,
    size NVARCHAR(50),
    brand NVARCHAR(100),
    description NVARCHAR(MAX),
    images NVARCHAR(MAX)
);

drop table Ecommerce_Stg.dbo.Stg_SheinInfos;
CREATE TABLE Ecommerce_Stg.dbo.Stg_SheinInfos (
    product_id NVARCHAR(50),
    name NVARCHAR(255),
    category NVARCHAR(100),
    size NVARCHAR(500),
    color NVARCHAR(50),
    price_current NVARCHAR(50),
    price_original NVARCHAR(50),
    currency NVARCHAR(10),
    discount_percent INT,
    image_urls NVARCHAR(MAX),
    stock_quantity INT,
    stock_reserved INT,
    rating NVARCHAR(50),
    reviews_count INT,
    supplier_id NVARCHAR(50),
    supplier_name NVARCHAR(255),
    supplier_country NVARCHAR(100),
    supplier_email NVARCHAR(255),
    weight_kg NVARCHAR(50),
    warehouse_location NVARCHAR(100),
    shipping_options NVARCHAR(255),
    created_at DATE,
    last_update DATE,
    promo_code NVARCHAR(50),
    promo_discount INT,
    promo_valid_until DATE
);

CREATE TABLE Ecommerce_Stg.dbo.Stg_SheinCSV (
    url NVARCHAR(500),
    name NVARCHAR(255),
    sku NVARCHAR(100),
    price NVARCHAR(50),
    size NVARCHAR(255),
    brand NVARCHAR(100),
    description NVARCHAR(MAX),
    images NVARCHAR(MAX)
);


--src BDD:
  CREATE TABLE Ecommerce_Stg.dbo.Stg_category (
    category_id INT,
    category_name NVARCHAR(255),
    class_name NVARCHAR(255),
    load_date DATETIME DEFAULT GETDATE()
);

CREATE TABLE Ecommerce_Stg.dbo.Stg_Customers (
    cust_id INT,
    Fname NVARCHAR(100),
    Lname NVARCHAR(100),
    Date_of_birth DATE,
    gender NVARCHAR(10),
    E_mail NVARCHAR(255),
    phone NVARCHAR(50),
    credit_card NVARCHAR(100),
    street NVARCHAR(255),
    city NVARCHAR(100),
    country NVARCHAR(100),
    pass NVARCHAR(255),
    age INT,
    load_date DATETIME DEFAULT GETDATE()
);

CREATE TABLE Ecommerce_Stg.dbo.Stg_OrderProducts (
    order_id NVARCHAR(50),
    product_id NVARCHAR(50),
    order_quantity INT,
    load_date DATETIME DEFAULT GETDATE()
);

CREATE TABLE Ecommerce_Stg.dbo.Stg_Orders (
    order_id NVARCHAR(50),
    order_date DATETIME,
    order_status NVARCHAR(50),
    shipping_address NVARCHAR(500),
    shipping_date DATETIME,
    shipping_method NVARCHAR(100),
    estimated_date DATETIME,
    payment_id NVARCHAR(50),
    payment_type NVARCHAR(50),
    cust_id NVARCHAR(50),
    load_date DATETIME DEFAULT GETDATE()
);

CREATE TABLE Ecommerce_Stg.dbo.Stg_Products (
    product_id NVARCHAR(50),
    product_name NVARCHAR(255),
    size NVARCHAR(50),
    color NVARCHAR(50),
    in_stock INT,
    price DECIMAL(18,4),
    category_id INT,
    discount_value DECIMAL(18,4),
    load_date DATETIME DEFAULT GETDATE()
);

CREATE TABLE Ecommerce_Stg.dbo.Stg_Reviews (
    product_id NVARCHAR(50),
    customer_id NVARCHAR(50),
    rate INT,
    comment NVARCHAR(MAX),
    date_posted DATETIME,
    load_date DATETIME DEFAULT GETDATE()
);


-- creation des Dims:
CREATE TABLE Ecommerce_DW.dbo.DimCustomer (
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    cust_id NVARCHAR(50),
    Fname NVARCHAR(100),
    Lname NVARCHAR(100),
    gender NVARCHAR(10),
    Date_of_birth DATE,
    E_mail NVARCHAR(255),
    phone NVARCHAR(50),
    city NVARCHAR(100),
    country NVARCHAR(100)
);
drop table Ecommerce_DW.dbo.DimProduct;
CREATE TABLE Ecommerce_DW.dbo.DimProduct (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    product_id NVARCHAR(50),
    name NVARCHAR(255),
    category NVARCHAR(255),
    size NVARCHAR(500),
    color NVARCHAR(50),
    CurrentPrice NVARCHAR(50),
    OriginalPrice NVARCHAR(50),
    DiscountPercent NVARCHAR(50),
    StockQuantity INT,
    StockReserved INT,
    Rating NVARCHAR(50),
    ReviewsCount INT,
);

CREATE TABLE Ecommerce_DW.dbo.DimSupplier (
    SupplierKey INT IDENTITY PRIMARY KEY,
    SupplierID NVARCHAR(50),
    SupplierName NVARCHAR(255),
    SupplierCountry NVARCHAR(100),
    SupplierEmail NVARCHAR(255),
    SourceSystem NVARCHAR(50),
    StartDate DATETIME DEFAULT(GETDATE()),
    EndDate DATETIME NULL,
);

CREATE TABLE Ecommerce_DW.dbo.DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Day INT,
    DayName NVARCHAR(20),
    Month INT,
    MonthName NVARCHAR(20),
    Quarter INT,
    Year INT,
    Week INT
);

TRUNCATE TABLE Ecommerce_DW.dbo.DimDate;


CREATE TABLE Ecommerce_DW.dbo.DimCategory (
    CategoryKey INT IDENTITY PRIMARY KEY,
    CategoryName NVARCHAR(255),
);

drop table Ecommerce_DW.dbo.FactSales;
--creation de fact:
CREATE TABLE Ecommerce_DW.dbo.FactSales (
    SalesKey INT IDENTITY PRIMARY KEY,

    -- Foreign Keys
    ProductKey NVARCHAR(50) NOT NULL,
    CategoryKey INT NOT NULL,
    SupplierKey NVARCHAR(50) NOT NULL,
    DateKey INT NOT NULL,

    -- Measures
    CurrentPrice NVARCHAR(50),
    OriginalPrice NVARCHAR(50),
    DiscountPercent NVARCHAR(50),
    StockQuantity INT,
    StockReserved INT,
    Rating NVARCHAR(50),
    ReviewsCount INT,

    LoadDate DATETIME DEFAULT GETDATE()
);
