/* ==========================================================
PROJECT: Customer Intelligence & Churn Analytics Platform

Objective:
Analyze customer churn behavior, identify high-risk customer
segments, revenue loss drivers, and retention opportunities.

Dataset:
Telco Customer Churn Dataset

========================================================== */


/* ==========================================================
Q1. Total Customers
How many customers do we have?
========================================================== */

SELECT count(customerID) as Total_Customer
FROM telco_cusomer_churn;

/* ==========================================================
Q2. Churn Distribution
How many customers churned vs retained?
========================================================== */

SELECT Churn,  
count(Churn)
FROM telco_cusomer_churn
Group By Churn

/* ==========================================================
Q3. Churn Rate
What percentage of customers churned?
========================================================== */

SELECT Round(Count(Churn) *100/
(SELECT count(Churn)
FROM telco_cusomer_churn),2) as Churned_Percent
from telco_cusomer_churn
where Churn = 'Yes'

/* ==========================================================
Q4. Churn by Gender
Does churn differ by gender?
========================================================== */

Select Count(Churn)*100/
(Select Count(Churn)
from telco_cusomer_churn
where Gender = 'Female') as Female_Churn_rate
from telco_cusomer_churn
where Gender = 'Female' and Churn = 'Yes'

Select Count(Churn)*100/
(Select Count(Churn)
from telco_cusomer_churn
where Gender = 'Male') as Male_Churn_rate
from telco_cusomer_churn
where Gender = 'Male' and Churn = 'Yes'

/* ==========================================================
Q5. Churn by Senior Citizen
Are senior citizens more likely to churn?
========================================================== */


select count(SeniorCitizen)*100/
(
select count(SeniorCitizen)
from telco_cusomer_churn
where SeniorCitizen = 1
) as SCCR
from telco_cusomer_churn
where SeniorCitizen = 1 and Churn = 'Yes'

/* ==========================================================
Q6. Churn by Contract Type
Which contract type has the highest churn?
========================================================== */

select Count(Contract)*100/
(select Count(Contract)
from telco_cusomer_churn
where Contract ='Month-to-month'
) 
as MOM
from telco_cusomer_churn
where Contract ='Month-to-month' and Churn = 'Yes'


select Count(Contract)*100/
(select Count(Contract)
from telco_cusomer_churn
where Contract ='One year'
) 
as One_year
from telco_cusomer_churn
where Contract ='One year' and Churn = 'Yes'


select Count(Contract)*100/
(select Count(Contract)
from telco_cusomer_churn
 where Contract ='Two year'
) 
as Two_Year
from telco_cusomer_churn
where Contract ='Two year' and Churn = 'Yes'


/* ==========================================================
Q7. Churn by Tenure Bucket
0-12 Months
13-24 Months
25-48 Months
48+ Months

Select *
from telco_cusomer_churn;

Which tenure group churns the most?
========================================================== */
select count(tenure)*100/
(select count(tenure)
from telco_cusomer_churn
where tenure between 0 and 12 
)
as"0-12Month"

from telco_cusomer_churn
where tenure between 0 and 12
and Churn ="Yes"

--------------------------------------------
select count(tenure)*100/
(select count(tenure)
from telco_cusomer_churn
where tenure between 13 and 24
)
as"13to24month"

from telco_cusomer_churn
where tenure between 13 and 24
and Churn ="Yes"
---------------------------------------------------
select count(tenure)*100/
(select count(tenure)
from telco_cusomer_churn
where tenure between 25 and 48
)
as"25 to 48 month"

from telco_cusomer_churn
where tenure between 25 and 48
and Churn ="Yes"
-------------------------------------------------
select count(tenure)*100/
(select count(tenure)
from telco_cusomer_churn
where tenure > 48
)
as"more than 48 month"

from telco_cusomer_churn
where tenure > 48
and Churn ="Yes"


/* ==========================================================
Q8. Churn by Internet Service
Which internet service has the highest churn?
Select *
from telco_cusomer_churn;
========================================================== */
Select count(InternetService)*100/
(Select count(InternetService)
from telco_cusomer_churn
where InternetService = 'DSL') 
as ChurnRateDSL
from telco_cusomer_churn
where InternetService = 'DSL' 
and Churn = 'Yes'

-------------------------------------------------

Select count(InternetService)*100/
(Select count(InternetService)
from telco_cusomer_churn
where InternetService = 'Fiber optic') 
as ChurnRateDSL
from telco_cusomer_churn
where InternetService = 'Fiber optic' 
and Churn = 'Yes'


Select count(InternetService)*100/
(Select count(InternetService)
from telco_cusomer_churn
where InternetService = 'No') 
as ChurnRateDSL
from telco_cusomer_churn
where InternetService = 'No' 
and Churn = 'Yes'

/* ==========================================================
Q9. Churn by Online Security
Does online security impact churn?
========================================================== */

Select OnlineSecurity, count(OnlineSecurity) 
from telco_cusomer_churn
Group by OnlineSecurity

Select count(OnlineSecurity)*100/
(
Select count(OnlineSecurity)
from telco_cusomer_churn
where OnlineSecurity = 'Yes'
) as Yes_ChurnRate
from telco_cusomer_churn
where OnlineSecurity ='Yes'
and Churn = 'Yes'

Select count(OnlineSecurity)*100/
(
Select count(OnlineSecurity)
from telco_cusomer_churn
where OnlineSecurity = 'No'
) as Yes_ChurnRate
from telco_cusomer_churn
where OnlineSecurity ='No'
and Churn = 'Yes'

Select count(OnlineSecurity)*100/
(
Select count(OnlineSecurity)
from telco_cusomer_churn
where OnlineSecurity = 'No internet service'
) as Yes_ChurnRate
from telco_cusomer_churn
where OnlineSecurity ='No internet service'
and Churn = 'Yes'

/* ==========================================================
Q10. Total Revenue
How much revenue has the company generated?
========================================================== */

select round(sum(TotalCharges))
from telco_cusomer_churn


/* ==========================================================
Q11. Revenue Lost Due to Churn
How much revenue was lost because customers left?
========================================================== */
select round(sum(TotalCharges))
from  telco_cusomer_churn
where Churn = 'Yes'

/* ==========================================================
Q12. Average Monthly Charges by Churn Status
Do churned customers pay more or less?
========================================================== */

select round(AVG(TotalCharges)) as Churned_customer
from  telco_cusomer_churn
where Churn = 'Yes'

select round(AVG(TotalCharges)) as Non_Churned_customer
from  telco_cusomer_churn
where Churn = 'No' 

----------------------------------------------option2-----------------


SELECT Churn,
       ROUND(AVG(TotalCharges),2) AS Avg_Total_Charges
FROM telco_cusomer_churn
GROUP BY Churn;


/* ==========================================================
Q13. Churn by Payment Method
Which payment method has the highest churn?

Select PaymentMethod, count(PaymentMethod)
from telco_cusomer_churn
group by PaymentMethod

========================================================== */

Select PaymentMethod, Count(PaymentMethod) as ChurnedCustomer
from telco_cusomer_churn
where churn = 'Yes'
group by PaymentMethod
order by Count(Churn)DESC

/* ==========================================================
Q14. Churn by Paperless Billing
Does paperless billing affect churn?
========================================================== */

SELECT PaperlessBilling, Count(Churn)
from telco_cusomer_churn
where churn = 'Yes'
group by PaperlessBilling 

/* ==========================================================
Q15. Top 3 Customer Segments with Highest Churn
Identify the highest-risk customer groups.
========================================================== */

select Contract, count(*) as Churned_Customers
from telco_cusomer_churn
where Churn = 'Yes'
group by Contract
order by Churned_Customers desc


/* ==========================================================
Q16. Churn Rate by Contract Type
Which contract type has the highest churn rate?
========================================================== */

Select Contract, Count(*) as Total_Customer,
SUM( CASE   When Churn = 'Yes' then 1 else 0 End) as Churn_Customer,
Round(SUM(CASE when Churn = 'Yes' then 1 else 0 end)*100/Count(*),2) as ChurnRate
from telco_cusomer_churn
group by Contract

/* ==========================================================
Q17. Customer Segmentation using CASE WHEN
Classify customers as New, Regular, and Loyal customers.
========================================================== */

SELECT customerID,
       tenure,
       CASE
           WHEN tenure < 12 THEN 'New Customer'
           WHEN tenure BETWEEN 12 AND 48 THEN 'Regular Customer'
           ELSE 'Loyal Customer'
       END AS Customer_Segment
FROM telco_cusomer_churn

/* ==========================================================
Q18. High-Value Customers
Find customers whose MonthlyCharges are above average.
(Subquery)
========================================================== */

SELECT CustomerID,
       MonthlyCharges
FROM telco_cusomer_churn
WHERE MonthlyCharges >
(
    SELECT AVG(MonthlyCharges)
    FROM telco_cusomer_churn
)

/* ==========================================================
Q19. Churn Summary using CTE
Create a churn summary table using a CTE.
========================================================== */
With Churn_Summary as 
(Select Churn, count(*) as Total_Customer
from telco_cusomer_churn
group by Churn 
)
Select *
from Churn_Summary

/* ==========================================================
Q20. Rank Contract Types by Churn
Rank contract types based on churn count.
(Window Function)
========================================================== */

SELECT Contract,
       COUNT(*) AS Churned_Customers,
       RANK() OVER( ORDER BY COUNT(*) DESC) AS Contract_Rank
FROM telco_cusomer_churn
WHERE Churn = 'Yes'
GROUP BY Contract;




/* ==========================================================
FINAL BUSINESS INSIGHTS
==========================================================

1. Month-to-month customers have the highest churn rate.

2. Customers using Electronic Check show higher churn.

3. Fiber Optic users churn more frequently.

4. Senior Citizens exhibit higher churn behavior.

5. Long-term contracts significantly reduce churn.

6. High revenue is lost from churned customers,
   indicating retention opportunities.

7. New customers (<12 months tenure) are more
   likely to churn than loyal customers.

========================================================== */

