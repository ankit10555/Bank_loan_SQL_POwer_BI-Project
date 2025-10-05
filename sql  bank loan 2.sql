
use [Bank Loan DB];


select * from loan_data;

--- total loan application
select 
count(distinct id) as 'total loan applications'
from loan_data;


--- MTD Loan Application

select
	count(distinct Id) as 'Total LOAN application MTD'
from
dbo.loan_data
where month(issue_date)=(select month(max(issue_date)) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data);


--- (mtd-pmtd)/pmtd (Percentage increase)

With mtd as (select
	count(distinct Id) as 'mtd'
from
dbo.loan_data
where month(issue_date)=(select month(max(issue_date)) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)
),
pmtd as (select
	count(distinct Id) as 'pmtd'
from
loan_data
where month(issue_date)=(select month(Dateadd(month,-1,max(issue_date)))  from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)
)

select 
	mtd.mtd,pmtd.pmtd,
	Round((mtd.mtd*1.0-pmtd.pmtd*1.0)*100/pmtd*1.0,2)

from 
	mtd,pmtd;

-- funded amount

select 
	cast(Sum(loan_amount)/1000000.0 as decimal(10,2)) as total_funded_mount_in_million
from
	loan_data


select 
	cast(Sum(loan_amount)/1000000.0 as decimal(10,2)) as total_funded_mount_in_million
from
	loan_data
where month(issue_date)=(select month(max(issue_date)) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)


select 
	cast(Sum(loan_amount)/1000000.0 as decimal(10,2)) as previous_total_funded_mount_in_million
from
	loan_data
where month(issue_date)=(select month(dateadd(month,-1,max(issue_date))) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)


select
	cast(sum(total_payment)/1000000 as decimal(10,2)) as total_payment 
from 
	loan_data;



select
	cast(sum(total_payment)/1000000 as decimal(10,2)) as total_payment_mtd 
from 
	loan_data
where month(issue_date)=(select month(max(issue_date)) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)
;

select 
	cast(Sum(total_payment)/1000000.0 as decimal(10,2)) as previous_total_funded_mount_in_million
from
	loan_data
where month(issue_date)=(select month(dateadd(month,-1,max(issue_date))) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data);

---avg intrest rate
select 
	round(avg(int_rate)*100,2) as Avg_Interest_Rate
from 
	loan_data

select 
	round(avg(int_rate)*100,2) as Avg_Interest_Rate_mtd
from 
	loan_data
where month(issue_date)=(select month(max(issue_date)) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)
;

select 
	round(avg(int_rate)*100,2) as Avg_Interest_Rate_pmtd
from 
	loan_data
	loan_data
where month(issue_date)=(select month(dateadd(month,-1,max(issue_date))) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data);
;

--- DTI
select 
	round(avg(dti)*100,2) as Avg_Interest_Rate
from 
	loan_data

select 
	round(avg(dti)*100,2) as Avg_Interest_Rate_mtd
from 
	loan_data
where month(issue_date)=(select month(max(issue_date)) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)
;

select 
	round(avg(dti)*100,2) as Avg_Interest_Rate_pmtd
from 
	loan_data
	loan_data
where month(issue_date)=(select month(dateadd(month,-1,max(issue_date))) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data);
;

select
Cast(count(case when loan_status in('Fully Paid' ,'Current')then id end)*100.0/
count(id) as Decimal(10,2)) as good_loan_percentage
from  
loan_data;

select 
count(id) as good_loan_application
from loan_data
where loan_status='Fully Paid' or loan_status='Current';

select sum(loan_amount) as good_loan_funded_amount
from loan_data
where loan_status in('Fully Paid','Current');

select sum(total_payment) as good_loan_payment_amount
from loan_data
where loan_status in('Fully Paid','Current');

--- bad loan
select 
count(id) as bad_loan_application
from loan_data
where loan_status='Charged Off';


select
Cast(count(case when loan_status in('Charged Off')then id end)*100.0/
count(id) as Decimal(10,2)) as bad_loan_percentage
from  
loan_data;

select sum(loan_amount) as bad_loan_funded_amount
from loan_data
where loan_status in('Charged Off');

select sum(total_payment) as bad_loan_payment_amount
from loan_data
where loan_status in('Charged Off');


select
loan_status,
count(id) as total_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)',
Round(AVG(int_rate*100),2) as interest_rate,
Round(AVG(dti*100),2) as DTI
from
loan_data
group by loan_status;


--- pmtd

select
loan_status,
count(id) as total_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)',
Round(AVG(int_rate*100),2) as interest_rate,
Round(AVG(dti*100),2) as DTI
from
loan_data
where month(issue_date)=(select month(dateadd(month,-1,max(issue_date))) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)
group by loan_status;

--- mtd
select
loan_status,
count(id) as total_application,
Round(sum(loan_amount)*1.0/1000000,2) as 'total_funded_amount(millions)',
Round(sum(total_payment)*1.0/1000000,2) as 'total_recieved_amount(millions)',
Round(AVG(int_rate*100),2) as interest_rate,
Round(AVG(dti*100),2) as DTI
from loan_data
where month(issue_date)=(select month(max(issue_date)) from loan_data)
and year(issue_date)=(select year(max(issue_date)) from loan_data)
group by loan_status;