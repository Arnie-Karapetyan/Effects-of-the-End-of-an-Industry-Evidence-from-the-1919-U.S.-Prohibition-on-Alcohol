**** Regression Analysis 
**** Data extracted from IPUMS Oct 28 2025

**Packages
*ssc install reghdfe // high-dimentional fixed effects
*ssc install ftools // used for reghdfe

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"
capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"


*use "../Data-Census/data_panel_1910_1940.dta", clear // windows full count
*use "E:\c-data\temp-data\temp_data-ARE-age-lforce-ovar-ok.dta", clear
use "/Volumes/CCCOMA_X64FRE_EN-US_DV9/c-data/samples/temp_data_35.dta", clear

log using "results/regression_other_outcomes1.log", replace
********************************************************************************************************************

/*
foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = ARE*(year==`y')
}

* Testing other outcome variables

tabulate region, generate(region_choice)
reshape long region_choice, i(hikd year) j(region_num)
cmset hikd region_num year
cmxtmixlogit region_choice ARE1920 ARE1930 ARE1940, random(year) vce(cluster county_1910)
margins, at(ARE1920=(0 1) ARE1930=(0 1) ARE1940=(0 1))

cmxtmixlogit region_choice ARE1920 ARE1930 ARE1940, random(year) casevars(i.us_born i.age) vce(cluster county_1910)
*/

* General regression
areg occscore 1.ARE#(i.year) i.age i.us_born if year > 1910, absorb(county_1910) vce(cluster county_1910)

* Checking the probability of relocation - REGION
generate region_1910 = region if year==1910
bysort hik: egen region_baseline = max(region_1910)
generate region_changed = (region != region_baseline) if !missing(region) & !missing(region_baseline)
replace region_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen region_ever_changed = max(region_changed)

quietly eststo region_chan_areg: areg region_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, absorb(county_1910) vce(cluster county_1910)
quietly eststo region_chan_prob: probit region_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))
quietly eststo region_chan_log:  logit region_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))

esttab region_chan_areg region_chan_prob region_chan_log , ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Relocation -REGION- (checks by year)") ///
mtitles("areg" "probit" "logit") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Categories fixed by value in 1910") // nobaselevels removed

quietly eststo region_ever_chan_areg: areg region_ever_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, absorb(county_1910) vce(cluster county_1910)
quietly eststo region_ever_chan_prob: probit region_ever_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))
quietly eststo region_ever_chan_logi: logit region_ever_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))

esttab region_ever_chan_areg region_ever_chan_prob region_ever_chan_logi , ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Relocation -REGION- (ever relocated)") ///
mtitles("areg" "probit" "logit") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Categories fixed by value in 1910") // nobaselevels removed

* Checking the probability of relocation - COUNTY
generate county_changed = (ucounty != county_1910) if !missing(ucounty) & !missing(county_1910)
replace county_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen county_ever_changed = max(county_changed)

quietly eststo county_chan_areg: areg county_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, absorb(county_1910) vce(cluster county_1910)
quietly eststo county_chan_prob: probit county_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))
quietly eststo county_chan_logi: logit county_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))

esttab county_chan_areg county_chan_prob county_chan_logi , ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Relocation -COUNTY- (checks by year)") ///
mtitles("areg" "probit" "logit") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Categories fixed by value in 1910") // nobaselevels removed

quietly eststo county_ever_chan_areg: areg region_ever_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, absorb(county_1910) vce(cluster county_1910)
quietly eststo county_ever_chan_prob: probit region_ever_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))
quietly eststo county_ever_chan_logi:  logit region_ever_changed 1.ARE#(i.year) i.age i.us_born if year > 1910, vce(cluster county_1910)
margins, dydx(ARE) at(year=(1920 1930 1940))

esttab county_ever_chan_areg county_ever_chan_prob county_ever_chan_logi , ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Relocation -COUNTY- (ever relocated)") ///
mtitles("areg" "probit" "logit") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Categories fixed by value in 1910") // nobaselevels removed

cap log close _all