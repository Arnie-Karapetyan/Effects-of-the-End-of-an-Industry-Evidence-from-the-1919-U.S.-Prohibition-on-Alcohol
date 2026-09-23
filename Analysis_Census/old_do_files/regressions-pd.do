*** Recoding

*cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"

use "../Data-Census/data_panel_1910_1940.dta", clear // Full-count linked data


* Alchohol related employment indicator
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))

bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"

egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<20

drop if year==1910

areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
