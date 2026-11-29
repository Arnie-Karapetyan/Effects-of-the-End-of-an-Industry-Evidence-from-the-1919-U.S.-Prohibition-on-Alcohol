*==============================================================================*
* Project: Effects of the End of an Industry: Evidence from the 1919 U.S. 
*          Prohibition on Alcohol
* File:    00_make_example_data.do
* Purpose: Generate a synthetic IPUMS 1910-1940 linked dataset matching the 
*          exact codebook schema for public replication testing.
*==============================================================================*

clear all
set seed 12345
set obs 24000

* 1. Longitudinal Panel Structure: 2,500 individuals x 4 waves (1910-1940)
gen double id_num = ceil(_n / 4)
gen str21 hik = string(id_num, "%021.0f")
bysort hik: gen int year = 1900 + (_n * 10)

gen byte link1910 = 1
gen byte link1920 = 1
gen byte link1930 = 1
gen byte link1940 = 1
gen double slwt   = 1.0

* 2. Geography (independent random assignment across individuals)
bysort hik (year): gen int stateicp  = 13 + floor(runiform() * 30) if _n == 1
bysort hik (year): replace stateicp  = stateicp[1]
gen int statefip = 36

bysort hik (year): gen int countyicp = (1 + floor(runiform() * 40)) * 10 if _n == 1
bysort hik (year): replace countyicp = countyicp[1]
replace countyicp = countyicp + 10 if year > 1910 & runiform() < 0.22

* 3. Industry & Occupation (independent random treatment assignment)
bysort hik (year): gen double u_treat = runiform() if _n == 1
bysort hik (year): replace u_treat = u_treat[1]

gen int ind1950 = 105
replace ind1950 = 418 if u_treat < 0.12
replace ind1950 = 688 if u_treat >= 0.12 & u_treat < 0.24

bysort hik (year): gen int occ1950 = 200 + floor(runiform() * 10) if _n == 1
bysort hik (year): replace occ1950 = occ1950[1]
replace occ1950 = 750 if u_treat >= 0.24 & u_treat < 0.34

* 4. Raw IPUMS Demographics (independent across individuals)
bysort hik (year): gen int age10 = 18 + floor(runiform() * 36) if _n == 1
bysort hik (year): replace age10 = age10[1]
gen int age = age10 + (year - 1910)

bysort hik (year): gen byte sex     = cond(runiform() < 0.25, 2, 1) if _n == 1
bysort hik (year): replace sex     = sex[1]

bysort hik (year): gen byte race    = cond(runiform() < 0.20, 2, 1) if _n == 1
bysort hik (year): replace race    = race[1]

bysort hik (year): gen int bpl      = cond(runiform() < 0.25, 410, 36) if _n == 1
bysort hik (year): replace bpl      = bpl[1]
gen long bpld = bpl * 100

bysort hik (year): gen byte marst   = 1 + floor(runiform() * 6) if _n == 1
bysort hik (year): replace marst   = marst[1]

bysort hik (year): gen byte urban   = cond(runiform() < 0.65, 2, 1) if _n == 1
bysort hik (year): replace urban   = urban[1]

bysort hik (year): gen byte nchild  = floor(runiform() * 4) if _n == 1
bysort hik (year): replace nchild  = nchild[1]

bysort hik (year): gen byte sizepl  = 1 + floor(runiform() * 10) if _n == 1
bysort hik (year): replace sizepl  = sizepl[1]

gen byte labforce = 2
gen byte region   = 12
gen byte farm     = 1
gen int  birthyr  = year - age
gen byte citizen  = 0
gen byte school   = 1

* 5. Occupational Standing & Prestige Outcomes
gen int    occscore = max(3, min(80, round(rnormal(24, 6), 1)))
gen int    sei      = max(3, min(96, round(rnormal(30, 12), 1)))
gen int    presgl   = max(93, min(815, round(rnormal(350, 100), 1)))
gen double erscor50 = max(0, min(100, round(rnormal(50, 20), 0.1)))
gen double edscor50 = max(0, min(100, round(rnormal(45, 20), 0.1)))
gen int    npboss50 = max(1, min(1000, round(rnormal(450, 150), 1)))

drop id_num u_treat age10

save "../Data-Census/example_raw_census.dta", replace
display as result "Synthetic IPUMS dataset saved to ../Data-Census/example_raw_census.dta"