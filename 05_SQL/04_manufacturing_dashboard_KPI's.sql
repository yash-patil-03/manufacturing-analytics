USE manufacturing_db;

-- 1. Manufacture Quantity
SELECT SUM(Produced_Qty) AS Manufacture_Quantity
FROM fact_Production;

-- 2. Rejected Quantity
SELECT SUM(Rejected_Qty) AS Rejected_Quantity
FROM fact_Production;

-- 3. Processed Quantity
SELECT SUM(Processed_Qty) AS Processed_Quantity
FROM fact_Production;

-- 4. Wastage Rate %
SELECT ROUND(AVG(Wastage_Rate) * 100, 2) AS Wastage_Rata_Pct
FROM fact_Production;

-- 5. Employee Wise Rejected Quantity
SELECT 
    e.Employee_Name,
    SUM(f.Rejected_Qty) AS Rejected_Quantity
FROM fact_Production f
JOIN dim_Employee e ON f.Employee_Code = e.Employee_Code
GROUP BY e.Employee_Name
ORDER BY Rejected_Quantity DESC;

-- 6. Machine Wise Rejected Quantity
SELECT 
    f.Machine_Code,
    SUM(f.Rejected_Qty) AS Rejected_Quantity
FROM fact_Production f
GROUP BY f.Machine_Code
ORDER BY Rejected_Quantity DESC
LIMIT 5;

-- 7. Production Comparison Trend
SELECT 
    CONCAT(d.Month_Name, '-', d.Year) AS Month_Year,
    SUM(f.Produced_Qty) AS Produced_Qty
FROM fact_Production f
JOIN dim_Date d ON f.Date_FK = d.Date
GROUP BY d.Year, d.Month_Num, d.Month_Name
ORDER BY d.Year, d.Month_Num;

-- 8. Manufacture Vs Rejected
SELECT 
    SUM(Produced_Qty)  AS Produced_Quantity,
    SUM(Rejected_Qty)  AS Rejected_Quantity
FROM fact_Production;

-- 9. Department Wise Manufacture Vs Rejected
SELECT 
    dp.Dept_Name AS Department_Name,
    SUM(f.Produced_Qty)  AS Produced_Quantity,
    SUM(f.Rejected_Qty)  AS Rejected_Quantity
FROM fact_Production f
JOIN dim_Department dp ON f.Dept_ID = dp.Dept_ID
GROUP BY dp.Dept_Name
ORDER BY Produced_Quantity DESC;

-- 10. Buyer Wise Production
SELECT 
    b.Buyer_Name,
    SUM(f.Produced_Qty) AS Produced_Quantity
FROM fact_Production f
JOIN dim_Buyer b ON f.Buyer_ID = b.Buyer_ID
GROUP BY b.Buyer_Name
ORDER BY Produced_Quantity DESC;