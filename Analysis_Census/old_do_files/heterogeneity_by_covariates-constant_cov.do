**** Regression Analysis 
**** Data extracted from IPUMS Oct 28 2025

**Packages
*ssc install reghdfe // high-dimentional fixed effects
*ssc install ftools // used for reghdfe

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"
capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"


*use "../Data-Census/data_panel_1910_1940.dta", clear // windows full count

cap log close _all
log using "results/category_testing.log", replace
********************************************************************************************************************

* Panel Data Setting
* xtset hikd year

********************************************************************************************************************

*drop if sex == 1
*drop if age <=25
*drop if year == 1910

bysort hik(year): gen age1920 = age[1]

recode age1920 (min/25 = 1 "<=25")  ///
             (26/30 = 0 "26-30")    ///
             (31/35 = 1 "31-35")    ///
             (36/40 = 2 "36-40")    ///
             (41/45 = 3 "41-45")    ///
             (46/50 = 4 "46-50")    ///
             (51/55 = 5 "51-55")    ///
             , gen(cat_age)

*** need to create ARE * year dummies because i. notation does not work with center
foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = ARE*(year==`y')
}


********************************************************************************************************************

*** General Heterogeneity testing using OLS

areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)

** Children
generate child1910 = 0
replace child1910 = 1 if nchild>=1 & year == 1910
bysort hik (year): egen childind = max(child1910)

/*
generate has_child = 1 if nchild>=1 // indicator for if a worker has a child
replace has_child = 0 if nchild<=0
*/

quietly eststo no_child: areg occscore 1.ARE#(i.year) i.age i.us_born if childind==0, absorb(county_1910) vce(cluster county_1910)
quietly eststo with_child: areg occscore 1.ARE#(i.year) i.age i.us_born if childind==1, absorb(county_1910) vce(cluster county_1910)

esttab no_child with_child, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Children") ///
mtitles("No Children" "With Children") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Sub-groups at 1910 value") // nobaselevels removed

** Race
foreach r in 1 2 {
    quietly eststo race`r': areg occscore 1.ARE#(i.year) i.age i.us_born if race == `r', absorb(county_1910) vce(cluster county_1910)
} // Races other than black and white have too few observations to be useful for analysis

esttab race1 race2 , ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Race (Only Black and White are Important)") ///
mtitles("White" "Black" "Native" "Chinese" "Japanese" "Other Asian") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Sub-groups at 1910 value") // nobaselevels removed

** Country of Birth (USA or not)
quietly eststo born_not_us: areg occscore 1.ARE#(i.year) i.age if us_born==0, absorb(county_1910) vce(cluster county_1910)
quietly eststo born_in_us: areg occscore 1.ARE#(i.year) i.age if us_born==1, absorb(county_1910) vce(cluster county_1910)

esttab born_not_us born_in_us, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Country of Birth") ///
mtitles("Outside U.S." "In U.S.") ///
refcat( .age, nolabel) ///
drop( _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Sub-groups at 1910 value") // nobaselevels removed

** Urban Status
generate urban1910 = 0
replace urban1910 = 1 if urban==1 & year == 1910
bysort hik (year): egen urbanind = max(urban1910)

quietly eststo rural: areg occscore 1.ARE#(i.year) i.age i.us_born if urbanind==0, absorb(county_1910) vce(cluster county_1910)
quietly eststo urban: areg occscore 1.ARE#(i.year) i.age i.us_born if urbanind==1, absorb(county_1910) vce(cluster county_1910)

esttab rural urban, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Urban Status") ///
mtitles("Rural" "Urban") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Sub-groups at 1910 value") // nobaselevels removed

** Region
generate region1910 =.
replace region1910 = region if year == 1910
bysort hik (year): egen regionind = max(region1910)

foreach r in 11 12 21 22 31 32 33 41 42 {
    quietly eststo region`r': areg occscore 1.ARE#(i.year) i.age i.us_born if regionind == `r', absorb(county_1910) vce(cluster county_1910)
}

esttab region11 region12 region21 region22 region31 region32 region33 region41 region42, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Region") ///
mtitles("New England" "Mid Atlantic" "East North" "West North" "South Atlantic" "East South" "West South" "Mountain" "Other") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Sub-groups at 1910 value") // nobaselevels removed

** Metropolitan area
generate metro1910 =.
replace metro1910 = metro if year == 1910
bysort hik (year): egen metroind = max(metro1910)

quietly eststo not_met: areg occscore 1.ARE#(i.year) i.age i.us_born if metroind==1, absorb(county_1910) vce(cluster county_1910)
quietly eststo in_met_centr: areg occscore 1.ARE#(i.year) i.age i.us_born if metroind==2, absorb(county_1910) vce(cluster county_1910)
quietly eststo in_met_not_centr: areg occscore 1.ARE#(i.year) i.age i.us_born if metroind==3, absorb(county_1910) vce(cluster county_1910)

esttab not_met in_met_centr in_met_not_centr, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Metropolitan Status") ///
mtitles("Not in Metro" "In Metro C" "In Metro NC") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("C-Central; NC- Not Central. Sub-groups at 1910 value") // nobaselevels removed

** Farm status
generate farm1910 =.
replace farm1910 = farm if year == 1910
bysort hik (year): egen farmind = max(farm1910)

quietly eststo not_farm: areg occscore 1.ARE#(i.year) i.age i.us_born if farmind==1, absorb(county_1910) vce(cluster county_1910)
quietly eststo farm: areg occscore 1.ARE#(i.year) i.age i.us_born if farmind==2, absorb(county_1910) vce(cluster county_1910)

esttab not_farm farm, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Farm Status") ///
mtitles("Not on Farm" "On Farm") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Sub-groups at 1910 value") // nobaselevels removed

** Age category
generate age1910 =.
replace age1910 = age if year == 1910
bysort hik (year): egen ageind = max(age1910)


foreach a in 1 2 3 4 5 {
    quietly eststo agecat`a': areg occscore 1.ARE#(i.year) i.us_born if cat_age == `a', absorb(county_1910) vce(cluster county_1910)
}

esttab agecat1 agecat2 agecat3 agecat4 agecat5, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD by Age Categories") ///
mtitles("<=25" "26-30" "31-35" "36-40" "41-45" "46-50" "51-55") ///
refcat( , nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate () /// 
nonotes addnotes("Sub-groups at 1910 value") // nobaselevels removed

********************************************************************************************************************

log close