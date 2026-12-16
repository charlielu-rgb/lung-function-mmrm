# Longitudinal Lung Function Analysis Using MMRM

**R | Clinical Biostatistics | MMRM | Longitudinal Data | SDTM | ADaM | QC**

## Project Overview

A simulated clinical trial analysis evaluating treatment effects
on lung function across four follow-up visits.

The project uses the mmrm::fev_data dataset, including
200 participants and 800 scheduled follow-up records.

## Key Findings

| Statistical result | Estimate |
|---|---:|
| Participants | 200 |
| Placebo | 105 |
| Treatment | 95 |
| Observed follow-up records | 537 |
| Visit 4 treatment effect | 5.004 |
| 95% confidence interval | 1.616 to 8.392 |
| P-value | 0.0041 |
| Supporting ANCOVA estimate | 4.826 |

The original analysis found a statistically significant
improvement in lung function at Visit 4.

## Statistical Methods

- Mixed Model for Repeated Measures (MMRM).
- Restricted maximum likelihood estimation.
- Unstructured covariance.
- Treatment-by-visit interaction.
- Baseline-by-visit interaction.
- Supporting ANCOVA.
- Covariance structure comparison.
- Illustrative missing-data sensitivity analysis.

## Programming Workflow

```mermaid
flowchart TD
    A[Clinical Trial Data] --> B[02 SDTM]
    B --> C[03 ADaM]
    C --> D[04 MMRM Analysis]
    D --> E[05 Sensitivity Analysis]
    E --> F[06 Statistical Reporting]
    F --> G[07 Quality Control]
```

## Repository Structure

| File | Purpose |
|---|---|
| [01_statistical_analysis_plan.md](01_statistical_analysis_plan.md) | Statistical analysis plan |
| [02_clinical_data_standardization.R](02_clinical_data_standardization.R) | DM and RE |
| [03_analysis_dataset_construction.R](03_analysis_dataset_construction.R) | ADSL and ADRE |
| [04_mmrm_analysis.R](04_mmrm_analysis.R) | Primary analysis |
| [05_sensitivity_analysis.R](05_sensitivity_analysis.R) | Supporting analyses |
| [06_tables_listings_figures.R](06_tables_listings_figures.R) | Statistical reporting |
| [07_quality_control.R](07_quality_control.R) | Automated validation |
| [08_run_analysis.R](08_run_analysis.R) | Execute all programs |

## Reproduce

```r
source("08_run_analysis.R")
```

## Scope

Educational analysis using simulated clinical trial data
and selected CDISC conventions.

The SAP is retrospective. MMRM assumes missing at random
conditional on the observed data and model.

The delta sensitivity exercise is illustrative rather than
a formal missing-not-at-random analysis.

Generated participant-level records remain local.
