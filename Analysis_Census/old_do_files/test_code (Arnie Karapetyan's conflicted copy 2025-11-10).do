/*
use "http://www.stata-press.com/data/r14/nlswork.dta", clear

gen temp = 1

reghdfe ln_wage age i.race, absorb(temp) cluster(idcode year)

*******

* https://www.statalist.org/forums/forum/general-stata-discussion/general/1669069-how-to-sample-panel-data-by-id-while-keeping-the-length-of-panel
* Fei Wang

webuse nlswork, clear
sort idcode year

egen tag = tag(idcode)

sample 5 if tag

bys idcode (year): keep if tag[1]


*****
webuse nlswork, clear
xtset idcode year*/


*** Recoding

*cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

use "../Data-Census/usa_00030.dta", clear // Full-count linked data
use "E:\c-data\usa_00030.dta\usa_00030.dta", clear
use "C:\Users\Arnie\Desktop\IPUMS\data1910-3.dta", clear
use "C:\Users\Arnie\Desktop\IPUMS\usa_00034.dta\usa_00034.dta", clear
use "../Data-Census/temp_data.dta", clear
use "C:\Users\Arnie\Desktop\IPUMS\usa_00035.dta\usa_00035.dta", clear

* Balancing the panel (drop missing) w/o hikd
local expected_T = 4
bysort hik: gen n_obs_per_panel = _N
drop if n_obs_per_panel != `expected_T'
drop n_obs_per_panel

* Alchohol related employment indicator -- Liberal 5 -- BEST
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"
* Dropping occupations with less than 5 alchohol related employed individuals in 1910
egen areocccount = sum(ARE & year==1910), by(occ1950)
drop if areocccount<100
*drop if areocccount<30 //new
*keep if inlist(occ1950, 290, 310, 342, 390, 490, 523, 594, 583, 632, 680, 683, 690, 750, 960, 970)

* Dropping if in unneeded category of labor force in 1910
generate oolf1910 = labforce==1 & year==1910
bysort hik(year): egen oolf = max(oolf1910)
drop if oolf==1
drop oolf1910 oolf //new

generate in_age_ind = inrange(age, 18, 55) & year == 1910
bysort hik (year): egen in_age = max(in_age_ind)
drop in_age_ind
tab in_age year
drop if in_age ==0
drop in_age //new
drop if age <=28 & year == 1920 // below possible age in 1920
drop if age <=38 & year == 1930 // below possible age in 1930
drop if age <=48 & year == 1940 // below possible age in 1940
drop if age >=65 & year == 1920 // above possible age in 1920
drop if age >=75 & year == 1930 // above possible age in 1930
drop if age >=85 & year == 1940 // above possible age in 1940

* Balancing the panel (drop missing) w/o hikd
local expected_T = 4
bysort hik: gen n_obs_per_panel = _N
drop if n_obs_per_panel != `expected_T'
drop n_obs_per_panel

* Dropping observations for the year 1910
*drop if year == 1910

tab occ1950 ARE if year ==1910, nolabel column

areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
preserve 
drop if year == 1910
areg occscore 1.ARE#(i.year) i.age i.us_born, absorb(county_1910) vce(cluster county_1910)
restore