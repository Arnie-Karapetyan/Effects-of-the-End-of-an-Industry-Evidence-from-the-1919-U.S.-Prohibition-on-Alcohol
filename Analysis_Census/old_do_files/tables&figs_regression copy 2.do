*** Tables and Figures: Regression Results

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

ssc install estwrite, replace

use "../Data-Census/temp_data_35-2.dta", clear
*use "E:\c-data\samples\temp_data_35.dta", clear

/*--------------

1. OLS For different outcome vars
2. Heterogeneity by covars
3. Tables

--------------*/

*****************************************************************************************************

*** Preamble

capture drop ARE
capture drop areocccount

* Liberal ARE definition
generate lib_eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen LIB_ARE = max(lib_eligible_alc_1910)
drop lib_eligible_alc_1910
label variable LIB_ARE "alchohol related employment - liberal"
egen lib_areocccount = sum(LIB_ARE & year==1910), by(occ1950)

* Conservative ARE definition
generate con_eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418))
bysort hik (year): egen CON_ARE = max(con_eligible_alc_1910)
drop con_eligible_alc_1910
label variable CON_ARE "alchohol related employment - conservative"
egen con_areocccount = sum(CON_ARE & year==1910), by(occ1950)

* Checking the probability of relocation - REGION
generate region_1910 = region if year==1910
bysort hik: egen region_baseline = max(region_1910)
generate region_changed = (region != region_baseline) if !missing(region) & !missing(region_baseline)
replace region_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen region_ever_changed = max(region_changed)

* Checking the probability of relocation - COUNTY
generate county_changed = (ucounty != county_1910) if !missing(ucounty) & !missing(county_1910)
replace county_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen migr = max(county_changed)

* Urban indicator
generate urbanind1910 =1 if urban ==1 & year==1910
replace urbanind1910 = 0 if urban ==0 & year==1910
bysort hik(year): egen urbanind = max(urbanind1910)
label variable urbanind "Urban in 1910"
label define URBANIND 0 "Rural in 1910" 1 "Urban in 1910"
label values urbanind URBANIND

* Children indicator
generate has_child1910 =1 if nchild>=1 & year==1910
replace has_child1910 = 0 if nchild==0 & year==1910
bysort hik(year): egen has_child2 = max(has_child1910)
label variable has_child2 "Has child in 1910"
label define HAS_CHILD2 0 "No child in 1910" 1 "Has child(ren) in 1910"
label values has_child2 HAS_CHILD2

* Race indicator
generate racei = 0 if race ==1 // white
replace racei = 1 if race != 1 // non-white
label variable racei "Non-white indicator"
label define RACEI 0 "White" 1 "Non-white"
label values racei RACEI

* Global variables for regression loops
global ARE LIB_ARE
global areocccount = lib_areocccount
global arenumber = 5
global ylist occscore sei presgl erscor50 edscor50 npboss50 migr
global xlist i.age i.urbanind i.sex i.race i.us_born i.has_child2
global zlist cat_age urbanind sex race us_born has_child2


*****************************************************************************************************

*** 1. OLS For different outcome vars

foreach y in $ylist {
    quietly eststo ols_reg_`y': areg `y' 1.$ARE#i.year $xlist if year>1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    estimates store ols_reg_`y'
}

*****************************************************************************************************

*** 2. Heterogeneity by covars

* Standard Regression
areg occscore 1.$ARE#(i.year) $xlist if year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

bysort hik(year): gen age1910 = age if year==1910
recode age1910 (min/25 = 1 "<=25")  ///
             (26/30 = 2 "26-30")    ///
             (31/35 = 3 "31-35")    ///
             (36/40 = 4 "36-40")    ///
             (41/45 = 5 "41-45")    ///
             (46/50 = 6 "46-50")    ///
             (51/55 = 7 "51-55")    ///
             , gen(cat_age_1910)
bysort hik: egen cat_age = max(cat_age_1910)
label define CAT_AGE 1 "<=25" 2 "26-30" 3 "31-35" 4 "36-40" 5 "41-45" 6 "46-50" 7 "51-55" 8 "56+"
label values cat_age CAT_AGE
Label variable cat_age "Age Category in 1910"

/*
foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = $ARE*(year==`y')
}
*/

/*
foreach y in $ylist {
    * Sex
        quietly eststo men_`y': areg `y' 1.$ARE#(i.year) $xlist if sex == 0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo women_`y': areg `y' 1.$ARE#(i.year) $xlist if sex == 1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Race
    foreach r in 0 1 {
        quietly eststo race`r'_`y': areg `y' 1.$ARE#(i.year) $xlist if racei == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    }
    * Country of Birth (USA or not)
        quietly eststo not_us_`y': areg `y' 1.$ARE#(i.year) $xlist if us_born==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo in_us_`y': areg `y' 1.$ARE#(i.year) $xlist if us_born==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Urban Status
        quietly eststo rural_`y': areg `y' 1.$ARE#(i.year) $xlist if urbanind==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo urban_`y': areg `y' 1.$ARE#(i.year) $xlist if urbanind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Age category
        foreach a in 1 2 3 4 5 {
            quietly eststo agec`a'_`y': areg `y' 1.$ARE#(i.year) $xlist if cat_age == `a' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    * Children
        quietly eststo no_child_`y': areg `y' 1.$ARE#(i.year) $xlist if has_child2==0  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo w_child_`y': areg `y' 1.$ARE#(i.year) $xlist if has_child2==1  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * White Men
        quietly eststo white_men_`y': areg `y' 1.$ARE#(i.year) $xlist if sex == 0 & racei == 0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
}

bysort hik(year): gen age1920 = age if year==1920
recode age1920 (min/25 = 1 "<=25")  ///
             (26/30 = 0 "26-30")    ///
             (31/35 = 1 "31-35")    ///
             (36/40 = 2 "36-40")    ///
             (41/45 = 3 "41-45")    ///
             (46/50 = 4 "46-50")    ///
             (51/55 = 5 "51-55")    ///
             , gen(cat_age)

foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = $ARE*(year==`y')
}

foreach y in $ylist {
    * Sex
        quietly eststo men_`y': areg `y' 1.$ARE#(i.year) i.age  i.us_born if sex == 0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo women_`y': areg `y' 1.$ARE#(i.year) i.age  i.us_born if sex == 1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Children
    capture generate has_child1910 =1 if nchild>=1 & year==1910
    capture replace has_child1910 = 0 if nchild==0 & year==1910
    capture bysort hik(year): egen has_child2 = max(has_child1910)
        quietly eststo no_child_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if has_child2==0  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo w_child_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if has_child2==1  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Race
    foreach r in 1 2 {
        quietly eststo race`r'_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if race == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    }
    * Country of Birth (USA or not)
        quietly eststo not_us_`y': areg `y' 1.$ARE#(i.year) i.age i.sex if us_born==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo in_us_`y': areg `y' 1.$ARE#(i.year) i.age i.sex if us_born==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Urban Status
    capture generate urbanind1910 =1 if urban ==1 & year==1910
    capture replace urbanind1910 = 0 if urban ==0 & year==1910
    capture bysort hik(year): egen urbanind = max(urbanind1910)
        quietly eststo rural_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if urbanind==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo urban_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if urbanind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Region
    capture generate region1910ind =region if year==1910
    capture bysort hik(year): egen regionind = max(region1910ind)
    foreach r in 11 12 21 22 31 32 33 41 42 {
        quietly eststo region`r'_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if regionind == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    }
    * Metropolitan area
    capture generate metro1910ind =metro if year==1910
    capture bysort hik(year): egen metroind = max(metro1910ind)
        quietly eststo not_met_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo in_met_centr_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==2 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo in_met_not_centr_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==3 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Farm status
    capture generate farm1910ind =farm if year==1910
    capture bysort hik(year): egen farmind = max(farm1910ind)
        quietly eststo no_farm_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if farmind==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        quietly eststo farm_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if farmind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    * Age category
        foreach a in 1 2 3 4 5 {
            quietly eststo agec`a'_`y': areg `y' 1.$ARE#(i.year) i.age i.sex i.us_born if cat_age == `a' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
}
*/


estwrite * using "../Data-Census/temp_data3", replace

/*
save "../Data-Census/temp_data1.dta", replace
estimates save "../Data-Census/temp_data1.ster", replace

