use [Bank Loan DB];

select * from loan_data;

select
month(issue_date) as month_num,
DATENAME(month,issue_date),
count(id) as total_loan_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)'
from
loan_data
group by DATENAME(month,issue_date),month(issue_date)
order by month(issue_date) desc;

select
address_state,
count(id) as total_loan_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)'
from
loan_data
group by address_state
order by Round(sum(loan_amount)*1.0/1000000,2) desc;

order by month(issue_date) desc;

select
term,
count(id) as total_loan_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)'
from
loan_data
group by term
order by Round(sum(loan_amount)*1.0/1000000,2) desc;

order by month(issue_date) desc;

select
emp_length,
count(id) as total_loan_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)'
from
loan_data
group by emp_length
order by Round(sum(loan_amount)*1.0/1000000,2) desc;

select
purpose,
count(id) as total_loan_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)'
from
loan_data
group by purpose
order by Round(sum(loan_amount)*1.0/1000000,2) desc;

select
home_ownership,
count(id) as total_loan_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)'
from
loan_data
group by home_ownership
order by Round(sum(loan_amount)*1.0/1000000,2) desc;