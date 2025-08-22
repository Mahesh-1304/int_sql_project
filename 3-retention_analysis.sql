WITH customer_last_purshased AS (
	SELECT
		customerkey,
		clean_name,
		orderdate,
		ROW_NUMBER() OVER (
			PARTITION BY customerkey
		ORDER BY
			orderdate DESC
		) AS rn,
		first_purchase_date,
			cohort_year
	FROM
		cohort_analysis
),
churned_customer AS (
	SELECT 
		customerkey,
		clean_name,
		orderdate AS Last_purchased_date,
		CASE 
			WHEN orderdate < (
				SELECT
					MAX(orderdate)
				FROM
					sales
			) - INTERVAL '6 month' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status,
			cohort_year
	FROM
		customer_last_purshased
	WHERE
		rn = 1
		AND first_purchase_date < (
			SELECT
				MAX(orderdate)
			FROM
				sales
		)- INTERVAL '6 month'
)
	SELECT 
	cohort_year ,
	customer_status,
	count(customerkey) AS numb_customers,
	sum(count(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	round(count(customerkey)/ sum(count(customerkey)) OVER(PARTITION BY cohort_year), 2) AS status_percentage
FROM
	churned_customer
GROUP BY
	cohort_year,
	customer_status;