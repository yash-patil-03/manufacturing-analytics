CREATE DATABASE manufacturing_db;
USE manufacturing_db;

-- 1. dim_Customer
CREATE TABLE dim_Customer (
    Customer_Code   VARCHAR(100),
    Customer_Name   VARCHAR(300),
    Customer_Type   VARCHAR(150),
    City            VARCHAR(150),
    Active          VARCHAR(100)
);

-- 2. dim_Buyer
CREATE TABLE dim_Buyer (
    Buyer_ID        VARCHAR(100),
    Buyer_Name      VARCHAR(300),
    Region          VARCHAR(150),
    Founded_Year    INT,
    Segment         VARCHAR(150)
);

-- 3. dim_Date
CREATE TABLE dim_Date (
    Date            DATE,
    Day             INT,
    Day_Name        VARCHAR(100),
    Week_Num        INT,
    Month_Num       INT,
    Month_Name      VARCHAR(100),
    Quarter         VARCHAR(100),
    Year            INT,
    Is_Weekend      VARCHAR(100),
    Season          VARCHAR(100)
);

-- 4. dim_Employee
CREATE TABLE dim_Employee (
    Employee_Code   VARCHAR(100),
    Employee_Name   VARCHAR(300),
    Department      VARCHAR(150),
    Level           VARCHAR(100)
);

-- 5. dim_Item
CREATE TABLE dim_Item (
    Item_Code       VARCHAR(150),
    Item_Name       VARCHAR(300),
    Department_Name VARCHAR(150),
    Item_Category   VARCHAR(150)
);

-- 6. dim_Machine
CREATE TABLE dim_Machine (
    Machine_Code    VARCHAR(100),
    Operation_Code  VARCHAR(100),
    Operation_Name  VARCHAR(150),
    Avg_Daily_Cost  FLOAT,
    Machine_Type    VARCHAR(150),
    Status          VARCHAR(100)
);

-- 7. dim_Operation
CREATE TABLE dim_Operation (
    Operation_Code          VARCHAR(100),
    Operation_Name          VARCHAR(150),
    Standard_Cost_Per_Hour  INT,
    Is_Automated            VARCHAR(100)
);

-- 8. dim_Department
CREATE TABLE dim_Department (
    Dept_ID             VARCHAR(100),
    Dept_Name           VARCHAR(150),
    Category            VARCHAR(300),
    Head_Count_Range    VARCHAR(100),
    Floor               VARCHAR(100)
);

-- 9. fact_Production
CREATE TABLE fact_Production (
    Doc_Num                 VARCHAR(100),
    Date_FK                 DATE,
    Buyer_ID                VARCHAR(100),
    Customer_Code           VARCHAR(100),
    Employee_Code           VARCHAR(100),
    Machine_Code            VARCHAR(100),
    Operation_Code          VARCHAR(100),
    Dept_ID                 VARCHAR(100),
    Item_Code               VARCHAR(150),
    Delivery_Status         VARCHAR(100),
    Is_Repeat_Order         VARCHAR(100),
    WO_Qty                  INT,
    Press_Qty               INT,
    Processed_Qty           INT,
    Produced_Qty            INT,
    Rejected_Qty            INT,
    Today_Manufactured_Qty  INT,
    Total_Qty               INT,
    Total_Value             FLOAT,
    Per_Day_Machine_Cost    FLOAT,
    Rejection_Rate_Pct      FLOAT,
    Efficiency_Rate_Pct     FLOAT,
    Machine_Utilization_Pct FLOAT,
    Cost_per_Unit           FLOAT,
    Wastage_Rate            FLOAT
);