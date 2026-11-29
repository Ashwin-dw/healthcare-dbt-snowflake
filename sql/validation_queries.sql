-- Confirm actual schema names with: SHOW SCHEMAS IN DATABASE HEALTHCARE_DW;
-- Default dbt schema naming with target DBT_DEV generally appends custom schemas.

select count(*) as raw_patient_count
from HEALTHCARE_DW.DBT_DEV_RAW.RAW_PATIENTS;

select count(*) as fact_claim_count
from HEALTHCARE_DW.DBT_DEV_MART.FACT_CLAIMS;

select claim_status, count(*) as claim_count, sum(claim_amount) as total_amount
from HEALTHCARE_DW.DBT_DEV_MART.FACT_CLAIMS
group by claim_status
order by claim_status;

select claim_id, count(*) as row_count
from HEALTHCARE_DW.DBT_DEV_MART.FACT_CLAIMS
group by claim_id
having count(*) > 1;
