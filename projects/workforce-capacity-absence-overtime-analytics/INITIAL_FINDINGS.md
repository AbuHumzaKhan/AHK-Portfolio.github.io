# Initial Findings — Workforce Capacity, Absence & Overtime

**Analysis window:** 1 July–30 November 2026  
**Dataset:** synthetic, seed `20261207`.

## Executive scorecard
- Raw shift rows: 54,519
- Valid shift rows: 54,515
- Removed raw rows: 4 (3 duplicate employee-date rows and 1 invalid negative-schedule row)
- Unique employees: 480
- Scheduled hours: 383,255.8
- Actual hours: 363,965.6
- Unplanned absence rate: 8.98%
- Worked-shift attendance rate: 86.88%
- Overtime: 30,910.4 hours
- Modeled overtime premium: $1,107,959.00
- Estimated capacity gap: 65,838.9 hours

## Observations
1. Customer Support has the highest modeled unplanned absence rate (10.95%); Finance is lowest (7.25%).
2. Logistics contributes the most overtime (7,983.3 hours).
3. August 2026 has the highest absence rate (9.37%).
4. Overtime premium is modeled as hourly cost × overtime × 1.5; it is not payroll actual.
5. Capacity gap is a directional planning proxy, not an audited demand measure.

## Recommendations
- Run a weekly department/site capacity review combining scheduled hours, absence, overtime and workload estimate.
- Investigate the highest-absence department with roster context before changing staffing policy.
- Review overtime by role and employee for fatigue, demand spikes and coverage constraints.
- Pilot cross-training or shift swaps where elevated absence and positive capacity gap coincide.
- Recalibrate workload estimates with real operational volumes before staffing-budget decisions.
- Reconcile modeled premium costs against payroll.

## Guardrails
Synthetic descriptive data; no causal claims. Absence denominator is all valid scheduled shifts; planned leave excluded only from numerator. Employee-level results are fictional and are not performance assessments.
