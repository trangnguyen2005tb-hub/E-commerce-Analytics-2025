USE sqlfinal;

-- B?ng Dim_Branch
CREATE TABLE Dim_Branch (
    Branch_ID INT PRIMARY KEY,
    Branch NVARCHAR(255),
    Brand_ID NVARCHAR(255)
);

-- B?ng Dim_Brand
CREATE TABLE Dim_Brand (
    Brand_ID NVARCHAR(255) PRIMARY KEY,
    Brand NVARCHAR(255)
);

-- B?ng Dim_Product_Catalog
CREATE TABLE Dim_Product_Catalog (
    Product_Catalog_ID INT PRIMARY KEY,
    Branch_ID INT,
    Product_Catalog NVARCHAR(255),
    FOREIGN KEY (Branch_ID) REFERENCES Dim_Branch(Branch_ID)
);

-- B?ng Dim_City
CREATE TABLE Dim_City (
    City_ID INT PRIMARY KEY,
    City NVARCHAR(255)
);

-- B?ng Dim_District
CREATE TABLE Dim_District (
    District_ID INT PRIMARY KEY,
    District NVARCHAR(255)
);

-- B?ng Dim_Customers
CREATE TABLE Dim_Customers (
    Customer INT IDENTITY(1,1) PRIMARY KEY,
    District_ID INT,
    City_ID INT,
    FOREIGN KEY (District_ID) REFERENCES Dim_District(District_ID),
    FOREIGN KEY (City_ID) REFERENCES Dim_City(City_ID)
);

-- B?ng Dim_Orders
CREATE TABLE Dim_Orders (
    Order_ID INT IDENTITY(1,1) PRIMARY KEY,
    Customer NVARCHAR(255),
    Date NVARCHAR(50),
    Delivery_date NVARCHAR(50),
    Delivery NVARCHAR(50),
    FOREIGN KEY (Customer) REFERENCES Dim_Customers(Customer)
);

-- B?ng Dim_Products
CREATE TABLE Dim_Products (
    Product_ID INT PRIMARY KEY,
    Product_Catalog_ID INT,
    Product_Name NVARCHAR(255),
    Model NVARCHAR(255),
    FOREIGN KEY (Product_Catalog_ID) REFERENCES Dim_Product_Catalog(Product_Catalog_ID)
);

-- B?ng Fact_Order_Details
CREATE TABLE Fact_Order_Details (
    Order_ID INT,
    Order_Code NVARCHAR(255),
    Source NVARCHAR(50),
    Product_ID INT,
    Quantity INT,
    Price DECIMAL(18,2),
    Cost_of_capital DECIMAL(18,2),
    Tax DECIMAL(18,2),
    Discount DECIMAL(18,2),
    Total DECIMAL(18,2),
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES Dim_Orders(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Dim_Products(Product_ID)
);
ALTER TABLE Dim_Branch
ADD CONSTRAINT FK_Dim_Branch_Brand
FOREIGN KEY (Brand_ID) REFERENCES Dim_Brand(Brand_ID);
