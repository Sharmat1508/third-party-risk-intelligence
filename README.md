# Third-Party Risk Management & Operational Risk Intelligence

**Business Analytics · Operational Risk · SQL · Python · Executive Reporting**

An end-to-end analytics case study designed to identify emerging third-party risks, evaluate monitoring gaps, and translate vendor performance data into actionable risk management decisions. The project simulates a financial services vendor portfolio from a second-line operational risk oversight perspective.

[Explore the notebook](TPRM_Risk_Intelligence_Portfolio.ipynb) · [Executive risk briefing](executive_brief.md) · [Prioritized review queue](review_queue.csv)

## Executive Dashboard

![Executive dashboard showing vendor risk exposure, monthly trends, and monitoring coverage](executive_dashboard.png)

## Key Findings

| Metric | Result |
|---|---:|
| Vendors monitored | 500 |
| Vendor-month observations analyzed | 6,000 |
| High-risk vendors | 54 (10.8%) |
| Vendors with emerging-risk signals | 138 |
| Overdue assessments | 80 |
| Vendors prioritized for review | 156 |

*Snapshot metrics reflect December 2025 in the simulated portfolio; risk flags can overlap.*

- **Emerging risk:** Portfolio high-risk exposure rose from 5.0% in January to 10.8% in December.
- **Technology risk:** Cloud & IT's high-risk observation rate increased from 11.36% in Q1 to 24.24% in Q4, making it a priority for investigation.
- **Control and monitoring gaps:** Identified 80 overdue and 3 unknown assessments in the December snapshot.
- **Concentration risk:** The top 10 vendors represented 16.4% of annual spend, a proxy for concentration requiring further dependency analysis.

## Analytical Approach

```mermaid
flowchart LR
    A[Vendor data] --> B[Data validation]
    B --> C[SQL risk scoring]
    C --> D[KRI and trend analysis]
    D --> E[Executive dashboard]
    E --> F[Risk review prioritization]
```

1. **Data quality:** Validated vendor identifiers and monthly observations, removed 30 duplicate records, and flagged 60 records with missing assessment status across the year.
2. **SQL analytics:** Used joins, CTEs, CASE expressions, aggregations, and the LAG window function to calculate risk scores and detect month-over-month deterioration.
3. **Risk monitoring:** Combined assessment status, severe incidents, SLA breaches, control failures, and vendor criticality into an explainable 0–100 point scoring framework. Flagged score increases of at least 20 points as emerging-risk signals.
4. **Independent challenge:** Tested alternative high-risk thresholds and evaluated their impact on review volumes and prioritization.
5. **Business intelligence:** Produced executive dashboards, monthly KPIs, and a prioritized vendor review queue for risk-informed decisions.

## Risk Analysis & Visualizations

### Portfolio risk trends

![Monthly vendor risk trend](risk_trend.png)

### Vendor category hotspots

![Risk by service category](category_hotspots.png)

### Assessment coverage

![Assessment monitoring coverage](assessment_coverage.png)

### Risk threshold sensitivity

![Sensitivity analysis comparing scoring thresholds](threshold_sensitivity.png)

## Strategic Recommendations

| Stakeholder | Recommended action |
|---|---|
| Business owners | Validate assessment evidence and establish remediation plans for overdue or unknown assessments. |
| Technology and service owners | Investigate Cloud & IT risk deterioration and critical service incidents. |
| Second-line risk management | Challenge scoring assumptions, prioritize the review queue, and escalate unresolved material risks. |
| Procurement and business continuity | Assess critical dependencies, provider substitutability, and recovery capabilities. |

## Technical Skills

Python, SQL (SQLite), Pandas, NumPy, Matplotlib, Google Colab, Data Validation, Statistical Sensitivity Analysis, Key Risk Indicators (KRIs), Third-Party Risk Management (TPRM), Operational Risk Analytics, Business Intelligence.

## Repository Guide & Reproducibility

| Resource | Description |
|---|---|
| [Portfolio notebook](TPRM_Risk_Intelligence_Portfolio.ipynb) | Complete reproducible analysis and visualizations |
| [Risk scoring SQL](risk_scoring.sql) | Risk scoring, classification and escalation rules |
| [Monthly KPI SQL](monthly_kpis.sql) | Portfolio-level risk monitoring |
| [Category risk SQL](category_risk.sql) | Risk exposure by service category |
| [Clean monitoring data](monitoring_clean.csv) | Validated vendor-month input data |
| [Scored observations](vendor_month_risk.csv) | Full analytical output |
| [Review queue](review_queue.csv) | Prioritized vendors for further investigation |
| [Metrics](metrics.json) | Machine-readable summary of findings |

To reproduce the analysis, download the notebook, upload it to [Google Colab](https://colab.research.google.com/), and select **Runtime → Run all**. The notebook generates the synthetic dataset, executes the SQL queries, creates the visualizations and exports the results without external data access or API keys.

## Data & Methodology Limitations

This independent portfolio project uses synthetic vendor data, not actual bank or Capital One records. The scoring weights and thresholds are illustrative assumptions, not validated regulatory ratings or probabilities of failure. Findings describe a simulated scenario and do not represent realized financial or operational improvements. The project is informed by the 2023 interagency guidance on third-party relationships; it is not a compliance assessment.

---
**Author: Tanya Sharma** | MS in Business Analytics
