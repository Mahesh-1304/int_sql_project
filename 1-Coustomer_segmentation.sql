WITH customer_ltv AS (
	SELECT
		customerkey,
		clean_name,
		SUM(total_revenue) AS total_ltv
	FROM
		cohort_analysis
	GROUP BY
		customerkey,
		clean_name
),
customer_segment AS (
	SELECT
		PERCENTILE_CONT(0.25) WITHIN GROUP (
		ORDER BY
			total_ltv
		) AS ltv_25th_percentile,
		PERCENTILE_CONT(0.75) WITHIN GROUP (
		ORDER BY
			total_ltv
		) AS ltv_75th_percentile
	FROM
		customer_ltv
),
segment_values AS (
	SELECT
		c.*,
		CASE
			WHEN c.total_ltv < cs.ltv_25th_percentile THEN '1-Low-Value'
			WHEN c.total_ltv <= cs.ltv_75th_percentile THEN '2-Mid-Value'
			ELSE '3-High-Value'
		END AS customer_segment
	FROM
		customer_ltv c,
		customer_segment cs
)
SELECT 
		customer_segment,
		SUM(total_Ltv) AS total_Ltv,
		count(customerkey ) AS total_customer,
		SUM(total_Ltv) / count(customerkey)AS avg_ltv
FROM
	segment_values
GROUP BY
	customer_segment
ORDER BY customer_segment DESC 