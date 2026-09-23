*** Recoding

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"
capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"

use "../Data-Census/data_panel_1910_1940.dta", clear // Full-count linked data

** Liberal

* Alchohol related employment indicator -- Liberal 30
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<30

drop if year==1910

eststo lib30: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

* Alchohol related employment indicator -- Liberal 20
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<20

drop if year==1910

eststo lib20: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

* Alchohol related employment indicator -- Liberal 10
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)

drop if areocccount<10

drop if year==1910

eststo lib10: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

* Alchohol related employment indicator -- Liberal 5 -- BEST
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)

drop if areocccount<5

drop if year==1910

eststo lib5: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

** Conservative

* Alchohol related employment indicator -- Conservative 30
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<30

drop if year==1910

eststo con30: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

* Alchohol related employment indicator -- Conservative 20
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<20

drop if year==1910

eststo con20: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

* Alchohol related employment indicator -- Conservative 10
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)

drop if areocccount<10

drop if year==1910

eststo con10: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

* Alchohol related employment indicator -- Conservative 5
preserve
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)

drop if areocccount<5

drop if year==1910

eststo con5: areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore

esttab lib* con*, ///
b(4) se(4) stats(r2, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted nobaselevels varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles( Liberal30 Liberal20 Liberal10 Liberal5 Conservative30 Conservative20 Conservative10 Conservative5) ///
refcat(1.treat_time 1.ind_alc .age, nolabel) ///
order() noconstant  /// 
indicate ("Age Effects = *.age" ) /// 
nonotes addnotes("Standard errors are in parenthesis. Sample size is 6,805,663 which is a 1\% subsample.")