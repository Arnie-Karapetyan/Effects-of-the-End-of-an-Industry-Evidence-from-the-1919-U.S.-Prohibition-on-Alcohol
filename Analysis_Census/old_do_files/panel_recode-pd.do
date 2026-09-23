*** Recoding

*cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"

use "../Data-Census/usa_00030.dta", clear // Full-count linked data

******************************************************************************************************
 
keep if inrange(age, 18, 55)

* Dropping un-needed obs
generate oolf1910 = labforce==1 & year==1910
bysort hik(year): egen oolf = max(oolf1910)
drop if oolf==1


*marst
generate marstn =.
replace marstn = 1 if marst ==1
replace marstn = 2 if marst ==2 |  marst ==3
replace marstn = 3 if marst ==4
replace marstn = 4 if marst ==5
replace marstn = 5 if marst ==6
replace marstn =.  if marst ==9
tab marstn
label variable marstn "marital status (new)"
label define MARSTN 1 "Married" 2 "Separated" 3 "Divorced" 4 "Widowed" 5 "Never married/single"
label values marstn MARSTN
drop marst
* some comparability issues -- resolved
* use MARSTN instead

****bpld
replace bpld =. if bpld == 999

*sei
replace sei =. if sei==0

*sex
replace sex = sex-1
label define SEXL 0 "male" 1 "female"
label value sex SEXL

*urban
replace urban = urban-1
label define URBANL 0 "rural" 1 "urban"
label value urban URBANL

*erscor50
replace erscor50 =. if erscor50 == 999.9

*countyicp
*Generating unique county variable w/o hikd
egen ucounty = group(stateicp countyicp)
generate county_1910 = ucounty if year == 1910
bysort hik (year): replace county_1910 = ucounty[1]
label variable ucounty "Unique county"
label variable county_1910 "county status in 1910"

* U.S. Born Indicator
generate us_born =.
replace us_born = 1 if inrange(bpl, 001, 120)
replace us_born = 0 if us_born!= 1
replace us_born =. if inlist(bpl, 997, 999)
label variable us_born "Born in United States"
label define USBORNL 0 "no" 1 "yes"
label value us_born USBORNL

******************************************************************************************************

* Balancing the panel (drop missing) w/o hikd
local expected_T = 4
bysort hik: gen n_obs_per_panel = _N
drop if n_obs_per_panel != `expected_T' 

keep hik year hhtype statefip metro city citypop urban multgen nchild nchlt5 nsibs sex age race hispan bpl nativity citizen us_born school labforce occ1950 ind1950 occscore sei presgl erscor50 edscor50 ucounty county_1910 marstn

save "../Data-Census/data_panel_1910_1940.dta", replace

exit

* 10% Sub-ample
set seed 1234
sort hik year
egen tag = tag(hik)
sample 10 if tag
bys hik (year): keep if tag[1]
*xtset hikd year

save "../Data-Census/data_panel_1910_1940_10sample.dta", replace