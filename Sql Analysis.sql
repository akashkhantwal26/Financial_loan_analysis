-- Understand the company's overall lending performance and financial position.

select count(*) as Total_Number_Of_Loans, sum(loan_amount) as Total_Loan_Amount_Distributed, 
sum(total_payment) as Total_Payment_Recieved, 
round(avg(loan_amount),2) as Avg_Loan_Amount, round(avg(int_rate)* 100,2)  as Avg_Interest_Rate,
sum(case when loan_status = 'Charged Off' then 1 else 0 end ) as Charged_Off_Loans,
sum(case when loan_status = 'Fully Paid' then 1 else 0 end ) as Fully_Paid_Loans,
sum(case when loan_status = 'Current' then 1 else 0 end ) as Current_Loans,
round(sum(total_payment) * 100 / sum(loan_amount),2)  as Overall_Loan_Payment_ratio
from financial_loan;

--  Comparison of fully paid vs charged-off vs current customers.

select loan_status as Loan_Status, count(*) as Total_Customers, sum(loan_amount) as Total_Loan_Amount, sum(total_payment) as Total_Payment_Amount, 
round(avg(loan_amount),2) as Avg_ChargedOff_Loan_Amount, round(avg(int_rate) * 100,2) as Avg_Interest_rate, round(avg(annual_income),2) as Avg_Annual_Income,
round(avg(dti),2) as Avg_DTI_Rate, round(avg(installment),2) as Avg_Installment
from financial_loan
where Loan_Status in ('Fully Paid','Charged Off','Current')
group by Loan_Status
order by Total_Customers desc;

-- Improve grade credit scoring and adjust interest rates according to borrower risk.

with CreditGrade_RiskAssessment as (
select grade as Grade, count(*) as Total_Loans, 
sum(case when loan_status = 'Charged Off' then 1 else 0 end ) as Charged_Off_Loans,
sum(case when loan_status = 'Fully Paid' then 1 else 0 end ) as Fully_Paid_Loans,
sum(case when loan_status = 'Current' then 1 else 0 end ) as Current_Loans,
avg(loan_amount) as Avg_Loan_Amount, avg(int_rate) * 100 as Avg_Interest_Rate, sum(loan_amount) as Total_Loan_Amount,
sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 /
nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end),0) as Default_rate,
dense_rank() over (order by sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 /
nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end),0)) as Lowest_To_Highest_Risk_Rank 
from financial_loan
group by Grade )
select Grade, Total_Loans, Charged_Off_Loans, Fully_Paid_Loans, Current_Loans, round(Avg_Loan_Amount,2) as Avg_Loan_Amount , 
round(Avg_Interest_Rate,2) as Avg_Interest_Rate , Total_Loan_Amount, round(Default_rate,2) as Default_rate, Lowest_To_Highest_Risk_Rank
from CreditGrade_RiskAssessment
order by Lowest_To_Highest_Risk_Rank ;

-- Develop income-based lending and risk assessment strategies.

select 
case when annual_income < 30000 then 'Low Income'
when annual_income <= 75000 then 'Middle Income'
when annual_income <= 150000 then 'High Income'
else 'Very High Income' end as Income_Categories ,
count(id) as Total_Loans, sum(annual_income) as Total_Annual_Inceome , round(avg(annual_income),2) as Average_Annual_Income, round(avg(loan_amount),2) as Average_Loan_Amount, round(avg(int_rate) * 100,2)as Avg_Interest_Rate, 
round(avg(loan_amount),2) as Avg_Loan_Amount, round(avg(total_payment),2) as Avg_Total_Payment,
sum(case when loan_status = 'Charged Off' then 1 else 0 end ) as Charged_Off_Loans,
sum(case when loan_status = 'Fully Paid' then 1 else 0 end ) as Fully_Paid_Loans,
round(sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 /
nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end),0),2) as Default_rate,
dense_rank() over(order by sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 /
nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end ),0 )) as Lowest_Risk_rank
from financial_loan
group by Income_Categories
order by Lowest_Risk_rank, case Income_Categories 
when 'Very High Income' then 1 
when 'High Income' then 2
when  'Mid Income' then 3
when 'Low Income' then 4 end ;

-- Loan Purpose and Customer Borrowing Behaviour.

with Purpose_Analysis as (
select purpose as Purpose, count(id) as Total_Loans, sum(loan_amount) as Total_Loan_Amount, sum(total_payment) as Total_PaymentRecieved_Amount, 
sum(case when loan_status = 'Charged Off' then 1 else 0 end ) as ChargedOff_Loans,
sum(case when loan_status = 'Fully Paid' then 1 else 0 end ) as FullyPaid_Loans,
sum(case when loan_status = 'Current' then 1 else 0 end ) as Current_Loans,
sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 / nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end),0) as Default_Rate
from financial_loan
group by Purpose),
rank_purpose as (
select *, 
dense_rank() over(order by Total_Loans desc) as Loan_Rank, dense_rank() over(order by Total_Loan_Amount desc) as Loan_AmountRank
from Purpose_Analysis)
select * 
from rank_purpose
order by Purpose desc;

-- Geographic loan performance analysis and percentages. 

with Geographic_Loan as (
select address_state as State_Code, count(id) as Total_Loans, sum(loan_amount) as Total_LoanAmount_Distributed, round(avg(loan_amount),2) as Avg_LoanAmount, sum(total_payment) as Total_Payments_Recieved, 
round(sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 / nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end),0),2) as Default_Rate
from financial_loan
group by State_Code),
State_Ranking as (
select *, dense_rank() over( order by Total_Loans desc) as Loan_Ranking, dense_rank() over (order by Total_LoanAmount_Distributed desc) as Loan_AmountRank, 
dense_rank() over (order by Total_Payments_Recieved desc) as Recieved_PaymentRank
from Geographic_Loan)
select * 
from State_Ranking
order by Loan_Ranking, State_Code;

-- Loan Term and Interest Rate Analysis.

with Loan_Term as (
select term as Term, count(id) as Total_Loans, sum(case when loan_status = 'Charged Off' then 1 else 0 end ) as ChargedOff_Loans,
sum(case when loan_status = 'Fully Paid' then 1 else 0 end ) as FullyPaid_Loans,
sum(case when loan_status = 'Current' then 1 else 0 end ) as Current_Loans, 
sum(loan_amount) as Total_LoanAmount, round(avg(loan_amount),2) as Avg_LoanAmount, 
round(avg(int_rate) * 100,2) as Avg_InterestRate, sum(total_payment) as Total_Payment_Recieved,
round(avg(total_payment),2) as Avg_Payment, round(sum(total_payment * 100) / nullif(sum(loan_amount),0),2) as Payment_To_Principal_Ratio,
round(sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 / nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end),0),2) as Default_Rate
from financial_loan
group by Term) 
select * 
from Loan_Term
order by Term desc;

-- Debt-to-Income (DTI) and Credit Risk Analysis.

 with Debt_To_Income as (
select avg(dti) * 100 as Average_DTI_Percentage,
sum(case when loan_status = 'Charged Off' then 1 else 0 end ) as ChargedOff_Loans,
sum(case when loan_status = 'Fully Paid' then 1 else 0 end ) as FullyPaid_Loans,
sum(case when loan_status = 'Current' then 1 else 0 end ) as Current_Loans,
case when dti <= 0.10 then 'Low'
when dti <= 0.20 then 'Medium'
when dti <= 0.25 then 'High'
else 'Very High' end as Dti_Groups,
round(sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 / nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end),0),2) as Default_Rate,
dense_rank() over(order by sum(case when loan_status = 'Charged Off' then 1 else 0 end ) * 100 /
nullif(sum(case when loan_status in ('Charged Off','Fully Paid') then 1 else 0 end ),0 )) as Lowest_Risk_rank
from financial_loan
where dti is not null
group by Dti_Groups)
select Lowest_Risk_rank, Dti_Groups, Default_Rate, round(Average_DTI_Percentage,2) as Average_DTI_Percentage
from Debt_To_Income
order by Lowest_Risk_rank,
case Dti_Groups 
when 'Low' then 1
when 'Medium' then 2
when 'High' then 3
when 'Very High' then 4 end ;

-- Monthly Lending Growth and Business Trends  

with monthly_analysis as (
select
date_format(str_to_date(issue_date, '%d-%m-%Y'),'%Y-%m') AS loan_month, count(id) as total_loans, sum(loan_amount) as total_loan_amount,
round(avg(loan_amount), 2) as avg_loan_amount,
sum(total_payment) as total_payments_received,
sum(case when loan_status = 'charged off' then 1 else 0 end) as charged_off_loans,
sum(case when loan_status in ('fully paid', 'charged off') then 1 else 0 end) as resolved_loans,
round(sum(case when loan_status = 'charged off' then 1 else 0 end) * 100.0 / nullif(sum(case when loan_status in ('fully paid', 'charged off') then 1 else 0 end), 0), 2) as default_rate
from financial_loan
where issue_date is not null
group by loan_month
),
monthly_growth as (
select *, 
lag(total_loan_amount) over (order by loan_month) as previous_month_loan_amount,
lag(total_loans) over (order by loan_month) as previous_month_loans,
round((total_loan_amount - lag(total_loan_amount) over (order by loan_month))* 100.0 /nullif(lag(total_loan_amount) over (order by loan_month),0), 2) as mom_loan_amount_growth,
round((total_loans - lag(total_loans) over (order by loan_month))* 100.0 /
nullif(lag(total_loans) over (order by loan_month),0), 2) as mom_loan_volume_growth
from monthly_analysis
)
select *
from monthly_growth
order by loan_month;

-- Improve customer segmentation, reduce potential defaults and strengthen credit approval decisions.

with borrower_risk_points as (
select id, member_id, emp_length, annual_income, grade, sub_grade, dti, int_rate, loan_amount, home_ownership, total_acc, loan_status,
case when grade = 'A' then 0
when grade = 'B' then 1
when grade = 'C' then 2
when grade = 'D' then 3
when grade = 'E' then 4
when grade = 'F' then 5 
when grade = 'G' then 6 else 1 end
+
case when cast(right(sub_grade, 1) as unsigned) in (4, 5) then 1 else 0 end as credit_points,
case when dti is null then 1
when dti < 0.10 then 0
when dti < 0.20 then 1
when dti <= 0.25 then 2
else 3 end as dti_points,

case when annual_income is null then 1
when annual_income >= 100000 then 0
when annual_income >= 50000 then 1
when annual_income >= 30000 then 2
else 3 end as income_points,

case when emp_length = '10+ years' then 0
when emp_length in ('5 years', '6 years', '7 years', '8 years', '9 years') then 1
when emp_length in ('1 year', '2 years', '3 years', '4 years') then 2
when emp_length = '< 1 year' then 3 else 1
end as employment_points,

case when annual_income is null or annual_income <= 0 then 1
when loan_amount / annual_income <= 0.10 then 0
when loan_amount / annual_income <= 0.20 then 1 
when loan_amount / annual_income <= 0.30 then 2
else 3 end as loan_income_points,

case when int_rate is null then 1
when int_rate < 0.10 then 0
when int_rate <= 0.15 then 1 else 2
end as interest_points,

case when home_ownership = 'own' then 0
when home_ownership = 'rent' then 2
else 1 end as ownership_points,

case when total_acc is null then 1
when total_acc > 20 then 0
when total_acc >= 10 then 1
else 2 end as account_points

from financial_loan
),
borrower_scores as (
select *, credit_points + dti_points + income_points + employment_points + loan_income_points + interest_points + ownership_points + account_points as total_risk_score
from borrower_risk_points
),
ranked_borrowers as (
select *,
case when total_risk_score <= 6 then 'low risk'
when total_risk_score <= 12 then 'medium risk'
else 'high risk'
end as risk_category,
row_number() over (order by total_risk_score desc, id) as risk_rank

from borrower_scores
)
select risk_rank, id, member_id, grade, sub_grade, annual_income, emp_length, dti, round(int_rate * 100, 2) as interest_rate,
loan_amount, home_ownership, total_acc, total_risk_score, risk_category, loan_status
from ranked_borrowers
where risk_category = 'high risk'
order by risk_rank
limit 100 ;

