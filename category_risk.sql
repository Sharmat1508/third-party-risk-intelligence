
SELECT category, COUNT(*) AS vendors,
 SUM(CASE WHEN risk_tier='High' THEN 1 ELSE 0 END) AS high_risk,
 ROUND(100.0*AVG(CASE WHEN risk_tier='High' THEN 1 ELSE 0 END),2) AS high_risk_pct,
 SUM(review_flag) AS review_queue, SUM(annual_spend) AS annual_spend
FROM risk WHERE month=(SELECT MAX(month) FROM risk)
GROUP BY category ORDER BY high_risk_pct DESC
