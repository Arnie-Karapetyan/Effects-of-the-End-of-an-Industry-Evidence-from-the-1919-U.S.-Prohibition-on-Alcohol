*** Recoding

*cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

*use "../Data-Census/usa_00033.dta", clear // Full-count linked data
*use "../Data-Census/data_save.dta", clear // windows full count
*use "C:\Users\Arnie\Desktop\IPUMS\usa_00035.dta\usa_00035.dta", clear
use "E:\c-data\data-backup\usa_00033.dta", clear // Full-count linked data


*use "E:\c-data\samples\temp_data_35.dta", clear
*log using "results/recode_panel_35.log", replace
******************************************************************************************************
/*
* Alchohol related employment indicator -- Liberal 5 -- BEST
generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"
*/

******************************************************************************************************

drop if age <=17 & year == 1910
drop if age <=27 & year == 1920
drop if age <=37 & year == 1930
drop if age <=47 & year == 1940
drop if age >=56 & year == 1910
drop if age >=66 & year == 1920
drop if age >=76 & year == 1930
drop if age >=86 & year == 1940

* Balancing the panel (drop missing) w/o hikd
local expected_T = 4
bysort hik: gen n_obs_per_panel = _N
drop if n_obs_per_panel != `expected_T'
drop n_obs_per_panel

* Dropping if not in correct age group in 1910
generate in_age_ind = inrange(age, 18, 55) & year == 1910
bysort hik (year): egen in_age = max(in_age_ind)
drop in_age_ind
tab in_age year
drop if in_age ==0
drop in_age //new

* Dropping if age not in range 18-55
*keep if inrange(age, 18, 55)

* Balancing the panel (drop missing) w/o hikd
local expected_T = 4
bysort hik: gen n_obs_per_panel = _N
drop if n_obs_per_panel != `expected_T'
drop n_obs_per_panel

* Dropping if in unneeded category of labor force in 1910
generate oolf1910 = labforce==1 & year==1910
bysort hik(year): egen oolf = max(oolf1910)
drop if oolf==1
drop oolf1910 oolf //new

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
*drop if areocccount<5
*drop if areocccount<30 //new
*drop areocccount



* Balancing the panel (drop missing) w/o hikd
local expected_T = 4
bysort hik: gen n_obs_per_panel = _N
drop if n_obs_per_panel != `expected_T'
drop n_obs_per_panel
* Dropping observations for the year 1910
*drop if year == 1910




******************************************************************************************************

*** Recoding 

*year
*no recoding needed

*region
replace region =. if inlist(region, 97, 99)

*farm
replace farm =. if farm == 9
replace farm = farm -1
label define FARML 0 "non-farm" 1 "farm"
label value farm FARML
* Some comparability issues

*nchlt5
* some comparability issues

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

*occscore
replace occscore =. if occscore==00 //Need to deal with top-coding

*versionhist
*no recoding needed

*sample
*no recoding needed

*statefip
replace statefip =. if statefip ==99

*enumdist
* use in conjunction with state of county to uniquely identify

*relate
* some comparability issues

*birthyr
replace birthyr=. if inlist(birthyr, 9996, 9997, 9998, 9999)

*citizen
replace citizen =. if  citizen==9

*sei
replace sei =. if sei==0

*histid
* no recoding needed

*serial
* no recoding needed

*city

*pernum
* no recoding needed

****related

****race
* changing race recoding needed

*school
replace school =. if inlist(school, 9, 8)
* check comparability and crosstab occupations.

*presgl

*subsamp
* no recoding needed 

*cntry
* no recoding needed

*perwt

*sex
replace sex = sex-1
label define SEXL 0 "male" 1 "female"
label value sex SEXL

*urban
replace urban = urban-1
label define URBANL 0 "rural" 1 "urban"
label value urban URBANL

*raced

*occ1950
replace occ1950 =. if inlist(occ1950, 997, 999)

*erscor50
replace erscor50 =. if erscor50 == 999.9

*hhwt
* no recoding needed

*gq

*nchild
* no recoding needed

*ag
replace age =. if age ==999

*bpl
replace bpl =. if bpl == 999

*ind1950

*edscor50
replace edscor50 =. if edscor50 == 999.9

******************************************************************************************************

*** Time indicator variables

generate treat_time = 1 if year > 1910 & year < 1940 // Treatement peiod indicator
replace treat_time = 0 if year < 1920
replace treat_time = 0 if year > 1930

generate treat_post = 1 if year > 1930              // Post treatement repeal indicator
replace treat_post = 0 if year < 1940

generate treat_poste_time = 1 if year >1910         // Within either treatement or repeal period indicator
replace treat_poste_time = 0 if year < 1920

* DiD var
generate treated = treat_time*ARE           // DiD indicator for prohibition period
generate poste = treat_post*ARE             // DiD indicator for post repeal of prohibition
generate treat_poste = treat_poste_time*ARE // DiD indicator for treat + poste

******************************************************************************************************

*** Some useful variables

* Generating unique county variable
egen ucounty = group(countyicp stateicp)
generate county_1910 = ucounty if year == 1910
bysort hik (year): replace county_1910 = ucounty[1]
order hik year ucounty county_1910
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

* Balancing the panel (drop missing) w/o hikd
local expected_T = 4
bysort hik: gen n_obs_per_panel = _N
drop if n_obs_per_panel != `expected_T'
drop n_obs_per_panel

*save "E:\c-data\samples\temp_data_35-3.dta", replace
*cap log close _all

******************************************************************************************************
/*
*** Saving the datasets

* Full-Count Sample
save "../Data-Census/data_panel_1910_1940.dta", replace

* 10% Sub-ample
set seed 1234
sort hik year
egen tag = tag(hik)
sample 10 if tag
bys hik (year): keep if tag[1]
*xtset hikd year

save "../Data-Census/data_panel_1910_1940_10sample.dta", replace