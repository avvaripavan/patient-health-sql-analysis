# Patient Health SQL Analysis

A T-SQL project that joins cleaned monthly patient records across three medical departments—Endocrinology, Cardiology, and Rheumatology—into a single unified view for trend analysis.

## Datasets
* `Cleaned_Endo_Data.csv` — Weight, HbA1c levels, and endocrinologist actions
* `Cleaned_Cardio_Data.csv` — Blood pressure readings, fluid retention, and cardiologist actions
* `Cleaned_Rheum_Data.csv` — Knee pain scores, average daily steps, and rheumatologist actions

## SQL Query
```sql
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
```
