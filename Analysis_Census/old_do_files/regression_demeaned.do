**** Regression Analysis 
**** Data extracted from IPUMS June 24 2025

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"
capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"


use "../Data-Census/data_panel_1910_1940.dta", clear // windows full count


********************************************************************************************************************

* Alchohol related employment indicator -- Liberal 5 -- BEST
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"
egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<5
drop if year==1910

********************************************************************************************************************

*** Regressions

drop if sex == 1

*** need to create ARE * year dummies because i. notation does not work with center
foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = ARE*(year==`y')
}

*** let's run the regression of interest
areg occscore ARE1920 ARE1930 ARE1940 i.age us_born, absorb(county_1910) vce(cluster county_1910)

*** install a package called center - not so hard to do it from first principles but easier with center

*ssc install center

*** for each variable, for each person i in county c, generate c_x(ic) = x(ic) - xbar(c) where xbar(c) is the county specific mean of x
*** the xi notation is the old Stata way of working with factor variables. Once in a while, it's really useful.  Here, it's needed for age to calculate demeaned age dummies
xi: bysort county_1910: center occscore ARE1920 ARE1930 ARE1940 i.age us_born

*** check that the coefficients in this regression (on the centered variables) produces identical estimates to areg
regress c_occscore c_ARE1920 c_ARE1930 c_ARE1940 c__Iage* c_us_born, vce(cluster county_1910)

