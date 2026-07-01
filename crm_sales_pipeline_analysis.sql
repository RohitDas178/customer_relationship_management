create DATABASE BUSINESS;
USE  BUSINESS;

CREATE TABLE accounts(
	account VARCHAR(50),
    sector VARCHAR(50),
    year_established INT ,
    revenue DOUBLE,
    employees INT ,
    office_location VARCHAR(50),
    subsidiary_of VARCHAR(50)
    );
CREATE TABLE sales_oppurtunities(
opportunity_id VARCHAR(50) PRIMARY KEY,
sales_agent VARCHAR(50),
product VARCHAR(50),
account VARCHAR(50),
deal_stage VARCHAR(10),
engage_date TIMESTAMP,
close_date TIMESTAMP,
cloase_value INT 
);

SELECT* FROM accounts;
SELECT * FROM sales_oppurtunities;

select close_date FROM sales_oppurtunities WHERE close_date IS NULL;
SELECT DISTINCT deal_stage FROM sales_oppurtunities;

CREATE TABLE dim_accounts AS 
SELECT
	account AS company_name,
    CASE 
		WHEN sector='technolgy' THEN 'Technology'
        WHEN sector='medical' THEN 'Medical'
        WHEN sector='retail' THEN 'Retail'
        WHEN sector='software' THEN 'Software'
        WHEN sector='entertainment' THEN 'Entertainment'
        ELSE sector
	END AS clean_sector,
    year_established,
    revenue,
    employees,
    office_location
FROM accounts ;

SELECT * FROM dim_accounts;

DROP TABLE IF EXISTS fact_sales_pipeline;
CREATE TABLE fact_sales_pipeline AS
SELECT
		opportunity_id,
        sales_agent,
        UPPER(product) AS clean_product,
        account AS company_name,
        deal_stage,
        engage_date,
        close_date,
        cloase_value AS deal_value
FROM sales_oppurtunities;

SELECT * FROM fact_sales_pipeline;

SELECT f.company_name,COUNT(*) as unmatched_deals
FROM fact_sales_pipeline f
LEFT JOIN dim_accounts d ON f.company_name=d.company_name
WHERE d.company_name IS NULL
GROUP BY f.company_name;


SELECT 
	SUM(CASE WHEN deal_stage='Won' THEN 1 ELSE 0 END) AS total_deals_won,
	SUM(CASE WHEN deal_stage='Lost' THEN 1 ELSE 0 END ) AS total_deals_lost,
	COUNT(*) AS total_completed_deals,
	ROUND(SUM(CASE WHEN deal_stage='Won' THEN 1 ELSE 0 END)/(COUNT(*))*100,2) AS win_rate_percentage
FROM fact_sales_pipeline; 

SELECT 
	a.clean_sector,
    COUNT(*) as deals_won,
    SUM(f.deal_value) AS total_revenue_generated
FROM fact_sales_pipeline f
JOIN dim_accounts a ON f.company_name=a.company_name
where f.deal_stage='Won'
GROUP BY a.clean_sector
ORDER BY total_revenue_generated DESC;

SELECT
	COUNT(*) AS total_won_deals,
    ROUND(AVG(DATEDIFF(close_date,engage_date)),1) AS avg_days_to_close
FROM fact_sales_pipeline
WHERE deal_stage='Won';
