**** Regression Analysis 
**** Data extracted from IPUMS June 24 2025

**Packages
*ssc install reghdfe // high-dimentional fixed effects
*ssc install ftools // used for reghdfe
*ssc install grqreg // quartile regression package
*ssc install xttest3 // panel data heteroskedasticity test

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"
capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"


use "../Data-Census/data_panel_1910_1940.dta", clear // windows full count

********************************************************************************************************************

* Panel Data Setting
*xtset hikd year

********************************************************************************************************************
/*
* Alchohol related employment indicator -- Liberal 5 -- BEST
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"
egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<5
drop if year==1910
*/
********************************************************************************************************************

*** Regressions

** Drop women? 
quietly eststo regular: areg occscore 1.ARE#(i.year) i.age i.us_born if year > 1910, absorb(county_1910) vce(cluster county_1910)
estimates store regular
quietly eststo men: areg occscore 1.ARE#(i.year) i.age i.us_born if sex == 0 & year > 1910, absorb(county_1910) vce(cluster county_1910)
estimates store men
quietly eststo women: areg occscore 1.ARE#(i.year) i.age i.us_born if sex == 1 & year > 1910, absorb(county_1910) vce(cluster county_1910)
estimates store women

/*
preserve 
drop if sex == 1
quietly eststo no_women: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
estimates store no_women
*/
esttab regular men women, ///
b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles("Regular" "Men" "Women") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("") // nobaselevels removed
restore

*estimates stats regular no_women

** Table 2
global ylist occscore sei presgl erscor50 edscor50 npboss50
foreach y in $ylist {
    quietly eststo ols_reg_`y': areg `y' 1.ARE#(i.year) i.age i.us_born if year>1910, absorb(county_1910) vce(cluster county_1910)
    estimates store ols_reg_`y'
}

esttab ols_reg_*, ///
b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles("Occscore" "Duncan Ind." "Prestige" "Earnings" "Education" "Nam-Powers-Boyd") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("") // nobaselevels removed

* Sex Effects
foreach y in $ylist {
    quietly eststo ols_sex_`y': areg `y' 1.ARE#(i.year) i.age i.us_born i.sex if year>1910, absorb(county_1910) vce(cluster county_1910)
    estimates store ols_sex_`y'
}

esttab ols_reg_occscore ols_sex_occscore, ///
b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles("Regular" "Sex Effects") ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("") // nobaselevels removed


/*
quietly eststo occscore1: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
quietly eststo sei1: areg sei 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
quietly eststo presgl1: areg presgl 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
quietly eststo erscore1: areg erscor50 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
quietly eststo edscore1: areg edscor50 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)

esttab occscore1 sei1 presgl1 erscore1 edscore1, ///
b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles(Occscore "Duncan Ind." Prestige Earnings Education) ///
refcat( .age, nolabel) ///
drop(0.us_born _cons) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("") // nobaselevels removed
*/

** Testing Regression Specifications
capture generate age2 = age^2
global controls age age2 nchild race marstn citypop nchlt5 urban us_born
foreach var in $controls {
    quietly eststo `var': areg occscore 1.ARE#(i.year) i.`var' if year > 1910, absorb(county_1910) vce(cluster county_1910)
    estimates store `var'
    }
quietly eststo full: areg occscore 1.ARE#(i.year) i.$controls if year > 1910, absorb(county_1910) vce(cluster county_1910)


esttab regular $controls full, ///
b(4) p(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles(Regular Age Age2 Child Race Marital Population Child5 Urban US_Born Full) ///
refcat( .age .age2 .nchild .race .citypop .marst .urban, nolabel) ///
drop( _cons) ///
indicate("Age Effects = *.age" "Age2 = *.age2"  "Children = *.nchild"  "Race = *.race"  "Population = *.citypop" "Marrital = *.marstn" "Children < 5 = *.nchlt5"  "Urban = *.urban"  "U.S. Born = *.us_born") /// 
order() noconstant ///
nonotes addnotes("") // nobaselevels removed

estimates stats regular $controls full
********************************************************************************************************************