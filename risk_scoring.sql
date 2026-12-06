
WITH scored AS (
 SELECT m.*, v.category, v.business_owner, v.critical, v.annual_spend,
        CASE WHEN assessment_status <> 'Current' THEN 25 ELSE 0 END
      + CASE WHEN severe_incidents > 0 THEN 25 ELSE 0 END
      + CASE WHEN sla_breaches >= 2 THEN 20 ELSE 0 END
      + CASE WHEN control_failures >= 2 THEN 20 ELSE 0 END
      + 10 * critical AS risk_score
 FROM monitoring m JOIN vendors v ON m.vendor_id = v.vendor_id
), changes AS (
 SELECT *, risk_score - LAG(risk_score) OVER
   (PARTITION BY vendor_id ORDER BY month) AS score_change
 FROM scored
)
SELECT *, CASE WHEN risk_score >= 50 THEN 'High'
               WHEN risk_score >= 25 THEN 'Medium' ELSE 'Low' END AS risk_tier,
          CASE WHEN risk_score >= 50 OR assessment_status = 'Unknown'
               OR (critical = 1 AND severe_incidents > 0)
               OR score_change >= 20 THEN 1 ELSE 0 END AS review_flag
FROM changes
