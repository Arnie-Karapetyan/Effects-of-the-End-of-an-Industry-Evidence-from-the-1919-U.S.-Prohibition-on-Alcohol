# Effects of the End of an Industry: Evidence from the 1919 U.S. Prohibition on Alcohol

**Author:** Arnie Karapetyan<br>
**Affiliation:** CUNY Hunter College, Department of Economics<br>
**Thesis Advisor:** Dr. Partha Deb<br>
**Contact:** arnie.karapetyan@gmail.com<br>

---

## Overview

This repository contains the replication package for my master's thesis, *"Effects of the End of an Industry: Evidence from the 1919 U.S. Prohibition on Alcohol."*

The package includes all code required to:

1. Import and clean historical Census panel microdata.
2. Clean data.
3. Estimate regression models.
4. Export all final summary tables and figures in LaTeX format.

# Replication Package: *Effects of the End of an Industry: Evidence from the 1919 U.S. Prohibition on Alcohol*

**Author:** Arnie Karapetyan
**Institution:** Hunter College, City University of New York (M.A. in Economics)
**Repository:** [github.com/Arnie-Karapetyan/thesis_replication](https://github.com/Arnie-Karapetyan/thesis_replication)

---

## Overview

This repository contains the Stata replication scripts, synthetic test dataset, and exported LaTeX table fragments for *"Effects of the End of an Industry: Evidence from the 1919 U.S. Prohibition on Alcohol."*

This thesis examines the labor market effects of the 1919 U.S. Prohibition of alcohol, using its sudden, nationwide elimination of the alcohol industry as a natural experiment to study industry-wide job displacement. I use linked full-count Census data from 1910–1940 to track individuals in alcohol-related employment over decades. I compare workers in alcohol-related employment in 1910 to observably similar workers in other industries, estimating effects on occupational standing and migration in 1920, 1930, and 1940. I find that workers in alcohol-related employment experienced persistent declines in occupational income, prestige, and socioeconomic status that lasted through Prohibition and after its 1933 repeal, indicating lasting career scarring rather than temporary displacement. Contrary to standard job-loss models, these workers were also less likely to migrate than their counterparts. This is likely because Prohibition eliminated alcohol-related jobs everywhere simultaneously, removing any incentive to relocate.

---

## Repository Structure

```text
thesis_replication/
├── Analysis_Census/
│   ├── 00_master.do                         # Master script: sets paths, installs packages, runs pipeline
│   ├── 00_make_example_data.do              # Generates synthetic 1910–1940 panel for pipeline testing
│   ├── recode_panel.do                      # Cleans raw IPUMS extract and enforces balanced 4-wave panel
│   ├── preamble.do                          # Defines ARE treatment groups, covariates, and global lists
│   ├── summary_stats.do                     # Generates pre-, during-, and post-Prohibition summary tables
│   ├── tables&figs_regression.do            # Estimates baseline OLS and demographic heterogeneity models
│   ├── tables&figs_reg_tables.do            # Exports main and heterogeneity regression tables (.tex)
│   ├── tables&figs_ARE_robustness_regs.do   # Estimates rare-occupation drop robustness checks
│   └── tables&figs_ARE_robustness_tables.do # Exports Liberal and Conservative ARE robustness tables (.tex)
├── Data-Census/
│   └── example_raw_census.dta               # Synthetic raw IPUMS dataset (tracked for code verification)
├── Tex_files/
│   ├── results/                             # Auto-generated LaTeX table fragments (.tex)
│   ├── My_Library3.bib                      # Bibliography database
│   └── jpe.bst                              # Journal of Political Economy BibTeX style file
├── .gitignore                               # Excludes proprietary Census .dta files, .ster, and .log files
└── README.md                                # Replication documentation
```
