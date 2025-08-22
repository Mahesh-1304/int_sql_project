SELECT
	cohort_year ,
	SUM(total_revenue) AS total_revenue,
	COUNT(DISTINCT customerkey ) AS total_customer,	
	SUM(total_revenue)/ count(DISTINCT customerkey ) AS customer_revenue
FROM
	cohort_analysis
GROUP BY
	cohort_year