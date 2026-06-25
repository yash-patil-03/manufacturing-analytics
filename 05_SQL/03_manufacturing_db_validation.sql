SELECT 
    f.*,
    b.Buyer_Name,
    c.Customer_Name,
    e.Employee_Name

FROM fact_Production f

JOIN dim_Buyer b
    ON f.Buyer_ID = b.Buyer_ID

JOIN dim_Customer c
    ON f.Customer_Code = c.Customer_Code

JOIN dim_Employee e
    ON f.Employee_Code = e.Employee_Code

JOIN dim_Date d
    ON f.Date_FK = d.Date