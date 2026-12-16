# Statistical Analysis Plan

## Objective

Evaluate treatment effects on lung function across
four scheduled follow-up visits.

## Data Source

Simulated clinical trial data from mmrm::fev_data.

## Analysis Population

- Placebo: 105 participants.
- Treatment: 95 participants.
- Total: 200 participants.

Participants with at least one observed follow-up
contribute to the primary MMRM.

## Endpoint

Change from baseline in FEV1 percentage.

The primary treatment comparison is at Visit 4.

## Primary Statistical Analysis

Mixed Model for Repeated Measures using:

- Treatment.
- Categorical visit.
- Treatment-by-visit interaction.
- Baseline FEV1.
- Baseline-by-visit interaction.
- Unstructured within-participant covariance.
- Restricted maximum likelihood estimation.

Report adjusted treatment differences, standard errors,
95% confidence intervals and two-sided p-values.

Use a significance level of 0.05.

## Supporting Analyses

- Visit 4 ANCOVA adjusted for baseline.
- Alternative covariance structures.
- Treatment-by-visit interaction test.
- Illustrative delta sensitivity analysis.

## Missing Data

Use observed follow-up measurements in the MMRM.

No single-value imputation is applied to the primary model.

The primary analysis assumes missing at random,
conditional on the observed data and model.

## Reporting

Generate statistical tables, figures and a participant listing.

## Quality Control

Validate participant counts, visit records, endpoint
derivations, treatment estimates and generated outputs.

## Scope

Retrospective educational SAP using simulated data.
