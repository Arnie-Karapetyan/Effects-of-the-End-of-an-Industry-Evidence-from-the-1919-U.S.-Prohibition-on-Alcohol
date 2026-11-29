if "$CLEAN_DATA" == "" global CLEAN_DATA "../Data_Census/temp_data_35-2.dta"
use "$CLEAN_DATA", clear

estimates clear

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

* Checking the probability of relocation - COUNTY
generate county_changed = (ucounty != county_1910) if !missing(ucounty) & !missing(county_1910)
replace county_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen migr = max(county_changed)

* Urban indicator
generate urbanind1910 =1 if urban ==1 & year==1910
replace urbanind1910 = 0 if urban ==0 & year==1910
bysort hik(year): egen urbanind_1910 = max(urbanind1910)
drop urbanind1910
label variable urbanind_1910 "Urban in 1910"
label define URBANIND 0 "Rural in 1910" 1 "Urban in 1910"
label values urbanind_1910 URBANIND

* Children indicator
generate has_child1910 =1 if nchild>=1 & year==1910
replace has_child1910 = 0 if nchild==0 & year==1910
bysort hik(year): egen has_child_1910 = max(has_child1910)
drop has_child1910
label variable has_child_1910 "Has child in 1910"
label define HAS_CHILD2 0 "No child in 1910" 1 "Has child(ren) in 1910"
label values has_child_1910 HAS_CHILD2

* Race indicator
generate racei = 0 if race ==1 // white
replace racei = 1 if race != 1 // non-white
label variable racei "Non-white indicator"
label define RACEI 0 "White" 1 "Non-white"
label values racei RACEI

* Age categories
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
label variable cat_age "Age Category in 1910"

* Job in 1910
generate job_1910_ind = occ1950 if year == 1910
bysort hik (year): egen job_1910 = max(job_1910_ind)
drop job_1910_ind
label variable job_1910 "Job in 1910" // based on occ1950 occupation designations

generate abvar = county_1910 * job_1910
label variable abvar "County-Job FE variable"

* Marital status indicator 1910
generate marstn1910 = marstn if year == 1910
bysort hik: egen marstn_1910 = max(marstn1910)
drop marstn1910
label variable marstn_1910 "Marital status in 1910"
label values marstn_1910 MARSTN

* Size of place of residence in 1910
generate size_place1910 = sizepl if year == 1910
bysort hik: egen sizepl_1910 = max(size_place1910)
drop size_place1910
label variable sizepl_1910 "Size of place of residence in 1910"
label values sizepl_1910 SIZEPL

****************************************************************************************************

* Global variables for regression loops

global ARE LIB_ARE // choice definition for ARE variable
global areocccount lib_areocccount // choice definition for occupation count variable
global arenumber = 5 // used for dropping outlier occupations with less than 5 people

global ylist occscore sei presgl erscor50 edscor50 npboss50 migr // Outcomes of interest
global xlist us_born cat_age marstn_1910 urbanind_1910 racei sex has_child_1910 // Covariates for regression

macro list ylist xlist arenumber areocccount ARE