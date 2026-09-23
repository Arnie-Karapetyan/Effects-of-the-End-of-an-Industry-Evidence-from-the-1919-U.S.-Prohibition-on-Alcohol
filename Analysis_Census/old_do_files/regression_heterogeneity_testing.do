**** Regression Analysis 
**** Data extracted from IPUMS June 24 2025

**Packages
*ssc install reghdfe // high-dimentional fixed effects
*ssc install ftools // used for reghdfe
*ssc install grqreg // quartile regression package
*ssc install xttest3 // panel data heteroskedasticity test
*ssc install center // used to center the data



capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"
capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"


use "../Data-Census/data_panel_1910_1940.dta", clear // windows full count

cap log close _all
log using "results/heterogeneity_testing.log", replace
********************************************************************************************************************

* Panel Data Setting
* xtset hikd year

********************************************************************************************************************

* Alchohol related employment indicator -- Liberal 5 -- BEST
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"
egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<5
drop if year==1910


* Taking a random sample of individuals - 50%
set seed 12345  // for reproducibility
bysort hik: gen temp = _n == 1  // identify unique individuals
gen random = runiform() if temp == 1
bysort hik (random): replace random = random[1]  // assign same random number to all observations for each individual
keep if random <= 0.50  // keep 10% of individuals (and all their time periods)
drop temp random


********************************************************************************************************************

*** Regressions

*drop if sex == 1

recode age (min/25 = 1 "<=100")   ///
             (25/30 = 2 "100-120") ///
             (30/35 = 3 ">120")    ///
             (40/45 = 4 ">120")    ///
             (50/max = 5 ">120")    ///
             , gen(cat_age)

*** need to create ARE * year dummies because i. notation does not work with center
foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = ARE*(year==`y')
}

*** let's run the regression of interest
quietly areg occscore ARE1920 ARE1930 ARE1940 i.age us_born, absorb(county_1910) vce(cluster county_1910)
quietly areg occscore ARE1920 ARE1930 ARE1940 i.cat_age us_born, absorb(county_1910) vce(cluster county_1910)

*** install a package called center - not so hard to do it from first principles but easier with center

*** for each variable, for each person i in county c, generate c_x(ic) = x(ic) - xbar(c) where xbar(c) 
*** is the county specific mean of x the xi notation is the old Stata way of working with factor variables.
*** Once in a while, it's really useful.  Here, it's needed for age to calculate demeaned age dummies.
xi: bysort county_1910: center occscore sei presgl erscor50 edscor50 ARE1920 ARE1930 ARE1940 i.age i.cat_age us_born

*** check that the coefficients in this regression (on the centered variables) produces identical estimates to areg
quietly regress c_occscore c_ARE1920 c_ARE1930 c_ARE1940 c__Iage* c_us_born, vce(cluster county_1910)
quietly regress c_occscore c_ARE1920 c_ARE1930 c_ARE1940 c__Icat_age* c_us_born, vce(cluster county_1910)

********************************************************************************************************************

** Heterogeneity testing

* code from:
* https://sites.google.com/site/econometricsacademy/econometrics-models/quantile-regression

global ylist c_occscore c_sei c_presgl c_erscor50 c_edscor50
global xlist c_ARE1920 c_ARE1930 c_ARE1940 c__Icat_age* c_us_born 

/*
* Descriptive statistics by quantile
sort $ylist
capture drop ycat
xtile ycat= $ylist, nq(4)
bysort ycat:sum $ylist $xlist

* Regression
reg $ylist $xlist
*/

* Quantile regressions for 25th, 50th, and 75th quantiles
foreach y of varlist $ylist {
    sort `y'
    capture drop ycat
    xtile ycat= `y', nq(4)
    bysort ycat:sum `y' $xlist
    quietly reg `y' $xlist
    quietly eststo ols_`y': reg `y' $xlist, vce(cluster county_1910)
    quietly eststo quantreg_`y'_25: qreg `y' $xlist, quantile(.25)
    quietly eststo quantreg_`y'_50: qreg `y' $xlist
    quietly eststo quantreg_`y'_75: qreg `y' $xlist, quantile(.75)
    esttab ols_`y' quantreg_`y'_25 quantreg_`y'_50 quantreg_`y'_75, ///
    b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
    nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
    title("Effect of Prohibition on Workers Using DiD - `y'") ///
    refcat( .c__Icat_age_, nolabel) ///
    indicate ("Age Effects = *.c__Icat_age_" ) /// 
    drop(_cons) ///
    order() noconstant  /// 
    nonotes addnotes("") 
}
/*
esttab quantreg*, ///
b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
drop(_cons) ///
order() noconstant  /// 
nonotes addnotes("") // nobaselevels removed
*/
/*
* Plot dependent variable by quantiles
qplot $ylist, recast(line)

* Plot coefficients for each regressor by quantiles
quietly qreg $ylist $xlist
grqreg, cons ci ols olsci

* Test for heteroskedasticity
quietly reg $ylist $xlist
estat hettest $xlist, iid
*/

** Finite Mixture Models

*FMM 2
foreach y of varlist $ylist {
    fmm 2, vce(cluster county_1910): regress `y' 1.ARE#(i.year)
    estimates store fmm
    margins, predict(class(1)) nose
    scalar m1_`y' = el(r(b),1,1)
    margins, predict(class(2)) nose
    scalar m2_`y' = el(r(b),1,1)
    margins, predict(classpr class(1)) nose
    scalar p1_`y' = el(r(b),1,1)
    margins, predict(classpr class(2)) nose
    scalar p2_`y' = el(r(b),1,1)
    eststo fmm1_`y': margins, dydx(*) predict(class(1)) post nose
    estadd scalar mean = m1_`y': fmm1_`y'
    estadd scalar prob = p1_`y': fmm1_`y'
    estimates restore fmm
    eststo fmm2_`y': margins, dydx(*) predict(class(2)) post nose
    estadd scalar mean = m2_`y': fmm2_`y'
    estadd scalar prob = p2_`y': fmm2_`y'
    esttab fmm1_`y' fmm2_`y', ///
    b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
    nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
    title("Effect of Prohibition on Workers Using DiD - `y'") ///
    order() noconstant ///
    nonotes addnotes("") 
}

/*
*FMM 3
foreach y of varlist $ylist {
    fmm 3, vce(cluster county_1910): regress `y' 1.ARE#(i.year)
    estimates store fmm
    margins, predict(class(1)) nose
    scalar m1_`y' = el(r(b),1,1)
    margins, predict(class(2)) nose
    scalar m2_`y' = el(r(b),1,1)
    margins, predict(class(3)) nose
    scalar m3_`y' = el(r(b),1,1)
    margins, predict(classpr class(1)) nose
    scalar p1_`y' = el(r(b),1,1)
    margins, predict(classpr class(2)) nose
    scalar p2_`y' = el(r(b),1,1)
    margins, predict(classpr class(3)) nose
    scalar p3_`y' = el(r(b),1,1)
    eststo fmm1_`y': margins, dydx(*) predict(class(1)) post nose
    estadd scalar mean = m1_`y': fmm1_`y'
    estadd scalar prob = p1_`y': fmm1_`y'
    estimates restore fmm
    eststo fmm2_`y': margins, dydx(*) predict(class(2)) post nose
    estadd scalar mean = m2_`y': fmm2_`y'
    estadd scalar prob = p2_`y': fmm2_`y'
    estimates restore fmm
    eststo fmm3_`y': margins, dydx(*) predict(class(3)) post nose
    estadd scalar mean = m3_`y': fmm3_`y'
    estadd scalar prob = p3_`y': fmm3_`y'
    esttab fmm1_`y' fmm2_`y' fmm3_`y', ///
    b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
    nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
    title("Effect of Prohibition on Workers Using DiD - `y'") ///
    order() noconstant ///
    nonotes addnotes("") 
}
*/

/*
fmm 2, vce(cluster county_1910): regress occscore 1.ARE#(i.year)
estimates store fmm

margins, predict(class(1)) nose
scalar m1 = el(r(b),1,1)

margins, predict(class(2)) nose
scalar m2 = el(r(b),1,1)

margins, predict(classpr class(1)) nose
scalar p1 = el(r(b),1,1)

margins, predict(classpr class(2)) nose
scalar p2 = el(r(b),1,1)

eststo fmm1: margins, dydx(*) predict(class(1)) post nose
estadd scalar mean = m1: fmm1
estadd scalar prob = p1: fmm1

estimates restore fmm
eststo fmm2: margins, dydx(*) predict(class(2)) post nose
estadd scalar mean = m2: fmm2
estadd scalar prob = p2: fmm2

esttab fmm1 fmm2, ///
b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
order() noconstant ///
nonotes addnotes("") // nobaselevels removed
*/

log close