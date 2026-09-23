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
xtset idcode year


*** Recoding

*cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

use "../Data-Census/usa_00030.dta", clear // Full-count linked data
use "E:\c-data\usa_00030.dta\usa_00030.dta", clear
use "C:\Users\Arnie\Desktop\IPUMS\data1910-3.dta", clear
use "C:\Users\Arnie\Desktop\IPUMS\usa_00034.dta\usa_00034.dta", clear
use "../Data-Census/temp_data.dta", clear
use "C:\Users\Arnie\Desktop\IPUMS\usa_00035.dta\usa_00035.dta", clear
use "/Volumes/CCCOMA_X64FRE_EN-US_DV9/c-data/temp-data/temp_data-ARE-age-lforce-ovar-ok.dta", clear
use "E:\c-data\temp-data\temp_data-ARE-age-lforce-ovar-ok.dta", clear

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
drop if areocccount<30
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



use "E:\c-data\data-backup\data_panel_33_noARE.dta", clear

generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"
egen areocccount = sum(ARE & year==1910), by(occ1950)
*drop if areocccount<30

foreach num of numlist 5 20 30 40 50 60 70 80 90 100 {
    quietly eststo lib`num': areg occscore 1.ARE#(i.year) i.age i.us_born i.sex if year >1910 & areocccount >= `num', absorb(county_1910) vce(cluster county_1910)
}

esttab lib*, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles("5" "20" "30" "40" "50" "60" "70" "80" "90" "100") ///
coeflabels( 1.ARE#1920.year "Effect in 1920" 1.ARE#1930.year "Effect in 1930" 1.ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() ///
indicate () ///
nonotes addnotes("Notes: P-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, and Birthplace included. Source: United States Census Bureau")

drop ARE areocccount

generate eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418))
bysort hik (year): egen ARE = max(eligible_alc_1910)
drop eligible_alc_1910
label variable ARE "alchohol related employment"
egen areocccount = sum(ARE & year==1910), by(occ1950)
*drop if areocccount<30

foreach num of numlist 5 20 30 40 50 60 70 80 90 100 {
    quietly eststo con`num': areg occscore 1.ARE#(i.year) i.age i.us_born i.sex if year >1910 & areocccount >= `num', absorb(county_1910) vce(cluster county_1910)
}

esttab con*, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using DiD") ///
mtitles("5" "20" "30" "40" "50" "60" "70" "80" "90" "100") ///
coeflabels( 1.ARE#1920.year "Effect in 1920" 1.ARE#1930.year "Effect in 1930" 1.ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() ///
indicate () ///
nonotes addnotes("Notes: P-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, and Birthplace included. Source: United States Census Bureau")


foreach num of numlist 5 20 30 40 50 60 70 80 90 100 {
    tab occ1950 ARE if year ==1910 & areocccount >= `num'
}


**********************************************************************************************

foreach num of numlist 5 20 30 40 50 {
describe occ1950 if year == 1910 & areocccount > `num'
}

capt prog drop appendmodels
*! version 1.0.0  14aug2007  Ben Jann
program appendmodels, eclass
    // using first equation of model
    version 8
    syntax namelist
    tempname b V tmp
    foreach name of local namelist {
        qui est restore `name'
        mat `tmp' = e(b)
        local eq1: coleq `tmp'
        gettoken eq1 : eq1
        mat `tmp' = `tmp'[1,"`eq1':"]
        local cons = colnumb(`tmp',"_cons")
        if `cons'<. & `cons'>1 {
            mat `tmp' = `tmp'[1,1..`cons'-1]
        }
        mat `b' = nullmat(`b') , `tmp'
        mat `tmp' = e(V)
        mat `tmp' = `tmp'["`eq1':","`eq1':"]
        if `cons'<. & `cons'>1 {
            mat `tmp' = `tmp'[1..`cons'-1,1..`cons'-1]
        }
        capt confirm matrix `V'
        if _rc {
            mat `V' = `tmp'
        }
        else {
            mat `V' = ///
            ( `V' , J(rowsof(`V'),colsof(`tmp'),0) ) \ ///
            ( J(rowsof(`tmp'),colsof(`V'),0) , `tmp' )
        }
    }
    local names: colfullnames `b'
    mat coln `V' = `names'
    mat rown `V' = `names'
    eret post `b' `V'
    eret local cmd "whatever"
end
sysuse auto, clear
eststo b1: quietly regress price weight
eststo b2: quietly regress price mpg
eststo b3: quietly regress price foreign
eststo bivar: appendmodels b1 b2 b3
eststo multi: quietly regress price weight mpg foreign
esttab b1 b2 b3 bivar, mtitles
esttab multi bivar, mtitles
eststo clear



* Latex Table 1
esttab men women no_child with_child race1 race2 ///
using results/regs_het_1.tex, replace /// 
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$")) ///
varwidth(20) modelwidth(10) alignment(cccc{.}{.}{-1}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("Sex" "Children" "Race" , pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "Men" "Women" ///
        "No Children" "Children" ///
        "White" "Black" ///
    ) ///
    coeflabels( ///
        1.$ARE#1920.year "\hspace{10pt} 1920" ///
        1.$ARE#1930.year "\hspace{10pt} 1930" ///
        1.$ARE#1940.year "\hspace{10pt} 1940" ///
    ) ///
    refcat(1.$ARE#1920.year "Effect in", nolabel) ///
    drop(*.age *.us_born *.sex _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity Analysis Using Constructed Variable Outcomes 1") ///
indicate() ///
nonotes addnotes("\begin{minipage}{14.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")



capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"

use "../Data-Census/temp_data1.dta", clear
estimates use "../Data-Census/temp_data1.ster"

esttab no_child_migr w_child_migr rural_migr urban_migr no_farm_migr farm_migr ///
using results/het_migration_2.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Birthplace" "Urban Stat." "Farm Stat." , pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Not U.S}" "\multicolumn{1}{c}{Born in U.S.}" ///
        "\multicolumn{1}{c}{Rural}" "\multicolumn{1}{c}{Urban}" ///
        "\multicolumn{1}{c}{Not Farm}" "\multicolumn{1}{c}{Farm}" ///
    ) ///
    coeflabels( ///
        1.$ARE#1920.year "Effect in 1920" ///
        1.$ARE#1930.year "Effect in 1930" ///
        1.$ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.us_born *.sex _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Migration") ///
indicate() ///
nonotes addnotes("\begin{minipage}{15cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

esttab no_child_occscore w_child_occscore rural_occscore urban_occscore no_farm_occscore farm_occscore ///
using results/het_occscore_2.tex, append /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("Birthplace" "Urban Stat." "Farm Stat." , pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Not U.S}" "\multicolumn{1}{c}{Born in U.S.}" ///
        "\multicolumn{1}{c}{Rural}" "\multicolumn{1}{c}{Urban}" ///
        "\multicolumn{1}{c}{Not Farm}" "\multicolumn{1}{c}{Farm}" ///
    ) ///
    coeflabels( ///
        1.$ARE#1920.year "Effect in 1920" ///
        1.$ARE#1930.year "Effect in 1930" ///
        1.$ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.us_born *.sex _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on OCCSCORE") ///
indicate() ///
nonotes addnotes("\begin{minipage}{15cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")
*/







/*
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

* Children indicator
generate has_child1910 =1 if nchild>=1 & year==1910
replace has_child1910 = 0 if nchild==0 & year==1910
bysort hik(year): egen has_child2 = max(has_child1910)


* Global variables for regression loops
global ARE LIB_ARE
global areocccount = lib_areocccount
global arenumber = 5
global ylist occscore sei presgl erscor50 edscor50 npboss50 migr
global xlist i.age i.urbanind i.sex i.race i.us_born i.has_child2
global zlist cat_age urbanind sex race us_born has_child2

*****************************************************************************************************

*** 1. OLS For different outcome vars
/*
foreach y in $ylist {
    quietly eststo ols_reg_`y': areg `y' 1.$ARE#i.year $xlist if year>1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    estimates store ols_reg_`y'
}
*/
*****************************************************************************************************

*** 2. Heterogeneity by covars

* Standard Regression
*areg occscore 1.$ARE#(i.year) $xlist if year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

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

foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = $ARE*(year==`y')
}

/*
foreach y in $ylist {
    * Sex
        levelsof sex, local(sex_levels)
        foreach s of local sex_levels {
            quietly eststo sex_`y': areg `y' 1.$ARE#(i.year) $xlist if sex == `s' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    * Race
        levelsof race, local(race_levels)
        foreach r of local race_levels {
            quietly eststo race`r'_`y': areg `y' 1.$ARE#(i.year) $xlist if race == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    * Country of Birth (USA or not)
        levelsof us_born, local(us_born_levels)
        foreach b of local us_born_levels {
            quietly eststo birth`b'_`y': areg `y' 1.$ARE#(i.year) $xlist if us_born == `b' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    * Urban Status
        levelsof urbanind, local(urbanind_levels)
        foreach u of local urbanind_levels {
            quietly eststo urbanind`u'_`y': areg `y' 1.$ARE#(i.year) $xlist if urbanind == `u' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    * Age category
        levelsof cat_age, local(cat_age_levels)
        foreach a in local cat_age_levels {
            quietly eststo agec`a'_`y': areg `y' 1.$ARE#(i.year) $xlist if cat_age == `a' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    * Children
        levelsof has_child2, local(child_levels)
        foreach c of local child_levels {
            quietly eststo child`c'_`y': areg `y' 1.$ARE#(i.year) $xlist if has_child2 == `c' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
}

foreach y in $ylist {
    foreach x of $xlist {
        quietly levelsof `x', local(levels_`x')
        foreach r of local levels_`x' {
            quietly eststo `x'_`r'_`y': areg `y' 1.$ARE#(i.year) $xlist if `x' == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    }    
}

foreach y in $ylist {
    foreach x in $xlist {
        quietly levelsof `x', local(levels_`x')
        foreach r of local levels_`x' {
            quietly eststo `x'_`r'_`y': areg `y' 1.$ARE#(i.year) $xlist if `x' == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    }    
}


foreach x of $xlist {
        quietly levelsof `x', local(levels_`x')
        foreach r of local levels_`x' {
            quietly eststo `x'_`r'_`y': areg occscore 1.$ARE#(i.year) $xlist if `x' == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    }


foreach y in $ylist{
    levelsof cat_age, local(age_levels)
    foreach a of local age_levels {
        areg `y' 1.$ARE#(i.year) $xlist if cat_age == `a' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    }
}

foreach y in $ylist{
    levelsof cat_age, local(age_levels)
    foreach x in 
    foreach a of local age_levels {
        areg `y' 1.$ARE#(i.year) $xlist if cat_age == `a' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    }
}


foreach y in $ylist {
    foreach x in $zlist {
        levelsof `x', local(levels_`x')
        foreach r of local levels_`x' { 
            reg `y' farm if `x' == `r' & year > 1910 & $areocccount >= $arenumber
        }
    }    
}


foreach y in $ylist {
    foreach x in $zlist {
        quietly levelsof `x', local(levels_`x')
        foreach r of local levels_`x' { 
            quietly eststo `x'_`r'_`y': areg `y' 1.$ARE#(i.year) $xlist if `x' == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    }    
}
estimates dir
*/
*/
/*
*** Summary Statistics table

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

do "preamble.do"

vl clear
vl create sumvars1 = (urbanindc1 sexc1 racec1 has_child2c1 us_bornc2 agenc*  )
vl create depvars1 = (occscore sei presgl npboss50 county_ever_changed)


/*
generate treat_time = inlist(year, 1920, 1930)
generate treat_post = (year == 1940)
generate treat_poste_time = inlist(year, 1920, 1930, 1940)
*/

* Initialize esttab to store results
eststo clear

* Pre-Period 1910
eststo baseline_preperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_poste_time==0 & LIB_ARE == 0 & lib_areocccount>=$arenumber
eststo ARE_preperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_poste_time==0 & LIB_ARE == 1 & lib_areocccount>=$arenumber

* Prohibition Presiod 1920, 1930
eststo baseline_prohibition: quietly estpost summarize $sumvars1 $depvars1 if treat_time==1 & LIB_ARE == 0 & lib_areocccount>=$arenumber
eststo ARE_prohibition: quietly estpost summarize $sumvars1 $depvars1 if treat_time==1 & LIB_ARE == 1 & lib_areocccount>=$arenumber

* Post Prohibition repeal 1940
eststo baseline_postperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_post==1 & LIB_ARE == 0 & lib_areocccount>=$arenumber
eststo ARE_postperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_post==1 & LIB_ARE == 1 & lib_areocccount>=$arenumber

******************************************************************************************************

* Stata Summary Table
esttab baseline_preperiod ARE_preperiod baseline_prohibition ARE_prohibition baseline_postperiod ARE_postperiod, ///
varwidth(25) modelwidth(10) /// 
nonumber nostar nodepvars noobs nomtitles /// 
cell("mean(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3f))") /// 
    mgroups("Pre-Prohibition" "Prohibition" "Post-Pohibition", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "Control" "ARE" ///
        "Control" "ARE" ///
        "Control" "ARE" ///
    ) ///
    coeflabel( ///
        urbanindc1 ". Urban" ///
        sexc1 ". Male" ///
        racec1 ". White" ///
        has_child2c1 ". Has Children" ///
        agenc1 ". <26" agenc2 ". 26-30" agenc3 ". 31-35" agenc4 ". 36-40" agenc5 ". 41-45" agenc6 ". 46-50" agenc7 ". 51-55" agenc8 ". 56+" ///
        us_bornc2 ". Born in United States" ///
        county_ever_changed ". Ever Changed County" ///
        occscore ". Occupation Score" ///
        sei ". Duncan Index" ///
        presgl ". Prestige Score" ///
        erscor50 ". Earning Score" ///
        edscor50 ". Education Score" ///
        npboss50 ". Nam-Powers-Boyd Score" ///
    ) ///
    refcat( ///§
        us_bornc2 "Covariates" ///
        agenc1 "Age" ///
        occscore "Dependant Vars." ///
        , nolabel ///
    ) ///
    drop( ///
    ) ///
    collabels(none) ///
    order(us_bornc2 racec1 sexc1  urbanindc1 has_child2c1) ///
title("Summary Statistics") ///
stats(N, label("N") fmt(%9.0fc)) ///
nonotes addnotes("Notes: Displays the means of the covariates and outcomes. The treatment periods are the Prohibition from 1920-1930 and Post-Prohibition 1940. People counted as having alcohol related employment (ARE) are the treatment group. Source: United States Census Bureau - Census Years 1910-1940.")

* Latex Summary Table
esttab baseline_preperiod ARE_preperiod baseline_prohibition ARE_prohibition baseline_postperiod ARE_postperiod /// 
using results/Summ_Stats7.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
varwidth(10) modelwidth(5) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs nomtitles /// 
cell("mean(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2fc))") /// 
    mlabels( ///
        "\multicolumn{1}{c}{Control}" "\multicolumn{1}{c}{ARE}" ///
        "\multicolumn{1}{c}{Control}" "\multicolumn{1}{c}{ARE}" ///
        "\multicolumn{1}{c}{Control}" "\multicolumn{1}{c}{ARE}" ///
    ) ///
    coeflabel( ///
        urbanindc1 "\hspace{10pt} Urban" ///
        sexc1 "\hspace{10pt} Male" ///
        racec1 "\hspace{10pt} White" ///
        has_child2c1 "\hspace{10pt} Has Children" ///
        agenc1 "\hspace{10pt} <26" agenc2 "\hspace{10pt} 26-30" agenc3 "\hspace{10pt} 31-35" agenc4 "\hspace{10pt} 36-40" agenc5 "\hspace{10pt} 41-45" agenc6 "\hspace{10pt} 46-50" agenc7 "\hspace{10pt} 51-55" agenc8 "\hspace{10pt} 56+" ///
        us_bornc2 "\hspace{10pt} Born in United States" ///
        county_ever_changed "\hspace{10pt} Ever Changed County" ///
        occscore "\hspace{10pt} Occupation Score" ///
        sei "\hspace{10pt} Duncan Index" ///
        presgl "\hspace{10pt} Prestige Score" ///
        erscor50 "\hspace{10pt} Earning Score" ///
        edscor50 "\hspace{10pt} Education Score" ///
        npboss50 "\hspace{10pt} Nam-Powers-Boyd Score" ///
    ) ///
    refcat( ///
        us_bornc2 "\textit{Covariates}" ///
        agenc1 "\textit{Age}" ///
        occscore "\textit{Dependant Vars.}" ///
        , nolabel ///
    ) ///
    drop( ///
    ) ///
    order(us_bornc2 racec1 sexc1  urbanindc1 has_child2c1) ///
    collabels(none) ///
    mgroups("Pre-Prohibition" "Prohibition" "Post-Pohibition", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
title("Summary Statistics") ///
stats(N, label("$\mathnormal{N}$") fmt(%9.0fc) layout("\multicolumn{1}{c}{@}")) ///
nonotes addnotes(\begin{minipage}{14cm} \footnotesize \vspace{2pt} \emph{Notes:}~Displays the means of the covariates and outcomes. The treatment periods are Prohibition from 1920-1930 and Post-Prohibition 1940. People counted as having alcohol-related employment (ARE) are the treatment group.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage})
*/


esttab age_reg county_job_absorb, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2" "N")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers") ///
mtitles("Normal" "County*Job") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat() ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")