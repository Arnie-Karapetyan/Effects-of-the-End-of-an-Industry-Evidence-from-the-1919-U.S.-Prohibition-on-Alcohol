*==============================================================================*
* Project: Effects of the End of an Industry: Evidence from the 1919 U.S. 
*          Prohibition on Alcohol
* Author:  Arnie Karapetyan
* File:    00_master.do
* Purpose: Master replication script — configures paths, verifies packages,
*          and executes the full Census analysis pipeline.
*==============================================================================*

clear all
set more off
version 18

*------------------------------------------------------------------------------*
* 1. Set Working Directory to Analysis_Census (Relative to Repo Root)
*------------------------------------------------------------------------------*
* Launch Stata from the thesis_replication root folder (or uncomment below):
* cd "/Users/arniekarapetyan/Desktop/thesis_replication"

capture cd "Analysis_Census"
if _rc != 0 {
    display as error "Please set Stata's working directory to the thesis_replication root folder first."
    exit 601
}

*------------------------------------------------------------------------------*
* 2. Verify & Install Required Community Packages
*------------------------------------------------------------------------------*
local packages estout estwrite
foreach pkg of local packages {
    capture which `pkg'
    if _rc != 0 {
        display as text "Installing missing package: `pkg'..."
        ssc install `pkg', replace
    }
}

*------------------------------------------------------------------------------*
* 2b. Toggle Dataset (1 = Synthetic Example Data, 0 = Full Census Microdata)
*------------------------------------------------------------------------------*
global USE_EXAMPLE = 1

if $USE_EXAMPLE == 1 {
    do "00_make_example_data.do"
    global RAW_INPUT  "../Data-Census/example_raw_census.dta"
    global CLEAN_DATA "../Data-Census/example_clean_panel.dta"
}
else {
    global RAW_INPUT  "../Data-Census/usa_00030.dta"
    global CLEAN_DATA "../Data-Census/temp_data_35-2.dta"
}

*------------------------------------------------------------------------------*
* 3. Execute Replication Pipeline
*------------------------------------------------------------------------------*
capture log close
log using "00_master.log", text replace

* Step 0: Recode raw panel (runs automatically on synthetic data; uncomment if rebuilding real data)
if $USE_EXAMPLE == 1 {
    do "recode_panel.do"
}

* Step 1: Summary statistics table
do "summary_stats.do"

* Step 2: Baseline and heterogeneity regressions (calls preamble.do internally)
do "tables&figs_regression.do"

* Step 3: Export main and heterogeneity LaTeX tables
do "tables&figs_reg_tables.do"

* Step 4: ARE liberal/conservative robustness regressions (calls preamble.do internally)
do "tables&figs_ARE_robustness_regs.do"

* Step 5: Export robustness LaTeX tables
do "tables&figs_ARE_robustness_tables.do"

display as result "Replication pipeline completed successfully."
log close