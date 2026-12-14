use hospital_db;

select
     count(*) as total_rows,
     count(wait_time_mins) as non_null_wait_time,
     count(*) - count(wait_time_mins) as null_wait_time_count
from patient_visits;

select department, 
     count(*) as total_visits,
     avg(wait_time_mins) as avg_wait_time,
     round(avg(wait_time_mins), 2)
from patient_visits
group by department;

-- Neurology tratment_cost ahh paapom
select department,
	 count(*) as total_visits,
     sum(treatment_cost) as total_treatment_cost,
     round(avg(treatment_cost) , 2)
from patient_visits
group by department
order by total_treatment_cost desc;

-- Ippo patient outcomes & quality paapom
select department,
     count(*) as readmitted_count
from patient_visits
where readmitted_30d  = 'Yes'
group by department
order by readmitted_count desc;
     
select department,
     count(*) as total_visits,
     sum(case when readmitted_30d = 'Yes' then 1 else 0 end),
     round(sum(case when readmitted_30d = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2)
from patient_visits
group by department;
     
select insurance_type,
	 count(*) as total_visits,
     round(avg(treatment_cost), 2) as avg_treatment_cost,
     round(avg(length_of_stay_days), 2) as avg_length_of_stay
from patient_visits
group by insurance_type
order by avg_treatment_cost desc;

select wait_time_bucket,
     count(*) as total_visits,
     round(avg(satisfaction_score), 2) as avg_satisfaction,
     round(avg(wait_time_mins), 2) as avg_wait_time
from patient_visits
group by wait_time_bucket
order by avg_satisfaction asc;

select age_group,
     count(*) total_visits,
     round(avg(treatment_cost), 2) as avg_treatment_cost,
     round(sum(case when readmitted_30d = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2)
from patient_visits
group by age_group
order by total_visits desc;

select department, insurance_type,
     count(*) as total_visits,
     round(avg(treatment_cost), 2) as avg_treatment_cost
from patient_visits
group by department, insurance_type
having count(*) >= 25
order by avg_treatment_cost desc;

-- create view
create view vw_department_kpis as
select department,
     count(*) as total_visits,
     round(avg(wait_time_mins), 2) as avg_wait_time,
     round(avg(treatment_cost), 2) as avg_treatment_cost,
     sum(case when readmitted_30d = 'Yes' then 1 else 0 end) as readmitted_count,
     round(sum(case when readmitted_30d = 'Yes' then 1 else 0 end) * 100.0 / count(*), 2) as readmission_rate_pct
from patient_visits
group by department;

select * from vw_department_kpis order by readmission_rate_pct desc;

-- window function

select department,
	 total_visits,
     readmission_rate_pct,
     dense_rank() over (order by readmission_rate_pct desc) as readmission_rank,
     dense_rank() over (order by avg_treatment_cost desc) as cost_rank
from vw_department_kpis
order by readmission_rank asc;

     
     
  
     
