SELECT 
    e.Month,
    e.Weight_lbs,
    e.HbA1c,
    e.Doctors_Action AS Endo_Action,
    c.Systolic_BP,
    c.Diastolic_BP,
    c.Fluid_Retention,
    c.Doctors_Action AS Cardio_Action,
    r.Knee_Pain_Score,
    r.Avg_Daily_Steps,
    r.Doctors_Action AS Rheum_Action
FROM pavan.[dbo].[Cleaned_Endo_Data] e
INNER JOIN Pavan.[dbo].[Cleaned_Cardio_Data] c 
    ON e.Month = c.Month
INNER JOIN Pavan.[dbo].[Cleaned_Rheum_Data] r 
    ON e.Month = r.Month;
