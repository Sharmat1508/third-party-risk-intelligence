
SELECT month, COUNT(*) AS vendors,
 SUM(CASE WHEN risk_tier='High' THEN 1 ELSE 0 END) AS high_risk,
 ROUND(100.0*AVG(CASE WHEN risk_tier='High' THEN 1 ELSE 0 END),2) AS high_risk_pct,
 SUM(CASE WHEN assessment_status='Overdue' THEN 1 ELSE 0 END) AS overdue,
 SUM(CASE WHEN assessment_status='Unknown' THEN 1 ELSE 0 END) AS unknown,
 SUM(severe_incidents) AS severe_incidents,
 SUM(CASE WHEN score_change>=20 THEN 1 ELSE 0 END) AS emerging,
 SUM(review_flag) AS review_queue
FROM risk GROUP BY month ORDER BY month
