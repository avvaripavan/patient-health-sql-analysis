SELECT 
    e.Month, 
    e.Weight_lbs, 
    CAST(e.HbA1c AS DECIMAL(4,1)) AS HbA1c, 
    e.Doctors_Action AS Endo_Action, 
    c.Systolic_BP, 
    c.Diastolic_BP, 
    c.Fluid_Retention, 
    c.Doctors_Action AS Cardio_Action, 
    r.Knee_Pain_Score, 
    r.Avg_Daily_Steps, 
    r.Doctors_Action AS Rheum_Action
FROM pavan.[dbo].[Cleaned_Endo_Data] e
INNER JOIN pavan.[dbo].[Cleaned_Cardio_Data] c 
    ON e.Month = c.Month
INNER JOIN pavan.[dbo].[Cleaned_Rheum_Data] r 
    ON e.Month = r.Month;
