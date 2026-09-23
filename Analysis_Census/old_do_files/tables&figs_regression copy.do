*** Tables and Figures: Regression Results

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

use "../Data-Census/temp_data_35-2.dta", clear
*use "E:\c-data\samples\temp_data_35.dta", clear

/*--------------

1. OLS For different outcome vars
2. Migration - County
3. Heterogeneity by covars
----3.1 Heterogeneity on Constructed Outcomes
----3.2 Heterogeneity on Migration Outcomes

--------------*/

*****************************************************************************************************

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

*****************************************************************************************************

global ARE LIB_ARE
global areocccount = lib_areocccount
global arenumber = 5

*** 1. OLS For different outcome vars
global ylist occscore sei presgl erscor50 edscor50 npboss50
foreach y in $ylist {
    quietly eststo ols_reg_`y': areg `y' 1.$ARE#i.year i.age i.sex i.us_born if year>1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    estimates store ols_reg_`y'
}

* Stata Table - Whole
esttab ols_reg_*, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using Constructed Variable Outcomes") ///
mtitles("Occscore" "Duncan Ind." "Prestige" "Earnings" "Education" "Nam-Powers-Boyd") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("Notes: P-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, and Birthplace included. Source: United States Census Bureau")

* Latex Table - Whole
esttab ols_reg_* /// 
using results/regs_ols_1.tex, replace /// 
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
varwidth(20) modelwidth(10) alignment(cccc{.}{.}{-1}) /// 
nonumber nostar nodepvars booktabs noobs /// 
title("Effect of Prohibition on Workers Using Constructed Variable Outcomes") ///
mtitles("Occscore" "Duncan Ind." "Prestige" "Earnings" "Education" "Nam-Powers") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("\begin{minipage}{16cm} \footnotesize \vspace{2pt} \emph{Notes:}~\mathnormal{p}-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")


* Stata Table - Split 1
esttab ols_reg_occscore ols_reg_sei ols_reg_presgl, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2" "N")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using Constructed Variable Outcomes 1") ///
mtitles("Occscore" "Duncan Ind." "Prestige" "Earnings" "Education" "Nam-Powers-Boyd") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat() ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Stata Table - Split 2
esttab ols_reg_erscor50 ols_reg_edscor50 ols_reg_npboss50, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2" "N")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using Constructed Variable Outcomes 2") ///
mtitles("Earnings" "Education" "Nam-Powers-Boyd") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat() ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Latex Table - Split 1 - OLS REGS
esttab ols_reg_occscore ols_reg_sei ols_reg_presgl /// 
using results/regs_ols_split_1.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
title("Effect of Prohibition on Worker Using Constructed Variable Outcomes 1") ///
mtitles("Occscore" "Duncan Ind." "Prestige") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("\begin{minipage}{9.1cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

* Latex Table - Split 2 - OLS REGS
esttab ols_reg_erscor50 ols_reg_edscor50 ols_reg_npboss50 ///
using results/regs_ols_split_2.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
title("Effect of Prohibition on Worker Using Constructed Variable Outcomes 2") ///
mtitles("Earnings" "Education" "Nam-Powers") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("\begin{minipage}{9.1cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

*****************************************************************************************************

*** 2. Migration - County

* Checking the probability of relocation - REGION
generate region_1910 = region if year==1910
bysort hik: egen region_baseline = max(region_1910)
generate region_changed = (region != region_baseline) if !missing(region) & !missing(region_baseline)
replace region_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen region_ever_changed = max(region_changed)

quietly eststo region_ever_chan_areg: areg region_ever_changed i.$ARE#i.year i.age i.sex i.us_born if year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

generate county_changed = (ucounty != county_1910) if !missing(ucounty) & !missing(county_1910)
replace county_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen county_ever_changed = max(county_changed)

quietly eststo county_ever_chan_areg: areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Stata Table
esttab county_ever_chan_areg, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Migration") ///
mtitles("County Level") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat() ///
drop(*.us_born *.sex *.age _cons) ///
order() noconstant  /// 
indicate () /// 
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau") // nobaselevels removed

* Latex Table - MIGR REGS
esttab county_ever_chan_areg /// 
using results/regs_migration_1.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
posthead(" ") ///
nonumber nomtitles nostar nodepvars booktabs noobs /// 
title("Effect of Prohibition on Migration") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("\begin{minipage}{5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

** Tables with reduced number of oucomes
esttab county_ever_chan_areg ols_reg_occscore ols_reg_sei ols_reg_presgl ols_reg_npboss50, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2" "N")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using Constructed Variable Outcomes 1") ///
mtitles("Migration" "Occscore" "Duncan Ind." "Prestige" "Nam-Powers-Boyd") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat() ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

esttab county_ever_chan_areg ols_reg_occscore ols_reg_sei ols_reg_presgl ols_reg_npboss50 ///
using results/regs_reduced_w_migr.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
title("Effect of Prohibition on Worker Using Constructed Variable Outcomes 2") ///
mtitles("Migration" "Occscore" "Duncan Ind." "Prestige" "Nam-Powers-Boyd") ///
coeflabels( 1.$ARE#1920.year "Effect in 1920" 1.$ARE#1930.year "Effect in 1930" 1.$ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.us_born *.age *.sex _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("\begin{minipage}{9.1cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")


*****************************************************************************************************

*** 3. Heterogeneity by covars

** 3.1 Heterogeneity on Constructed Outcomes

bysort hik(year): gen age1920 = age if year==1920

recode age1920 (min/25 = 1 "<=25")  ///
             (26/30 = 0 "26-30")    ///
             (31/35 = 1 "31-35")    ///
             (36/40 = 2 "36-40")    ///
             (41/45 = 3 "41-45")    ///
             (46/50 = 4 "46-50")    ///
             (51/55 = 5 "51-55")    ///
             , gen(cat_age)

*** need to create ARE * year dummies because i. notation does not work with center
foreach y of numlist 1920 1930 1940 {
	gen ARE`y' = $ARE*(year==`y')
}


* Standard Regression
areg occscore 1.$ARE#(i.year) i.age i.us_born if year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Sex
quietly eststo men:   areg occscore 1.$ARE#(i.year) i.age  i.us_born if sex == 0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo women: areg occscore 1.$ARE#(i.year) i.age  i.us_born if sex == 1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Children
capture generate has_child1910 =1 if nchild>=1 & year==1910
capture replace has_child1910 = 0 if nchild==0 & year==1910
capture bysort hik(year): egen has_child2 = max(has_child1910)
quietly eststo no_child:   areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if has_child2==0  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo with_child: areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if has_child2==1  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Race
foreach r in 1 2 {
    quietly eststo race`r': areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if race == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
} // Races other than black and white have too few observations to be useful for analysis

* Country of Birth (USA or not)
quietly eststo born_not_us: areg occscore 1.$ARE#(i.year) i.age i.sex if us_born==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo born_in_us:  areg occscore 1.$ARE#(i.year) i.age i.sex if us_born==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Urban Status
capture generate urbanind1910 =1 if urban ==1 & year==1910
capture replace urbanind1910 = 0 if urban ==0 & year==1910
capture bysort hik(year): egen urbanind = max(urbanind1910)
quietly eststo rural: areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if urbanind==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo urban: areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if urbanind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

/* Region
generate region1910ind =region if year==1910
bysort hik(year): egen regionind = max(region1910ind)
foreach r in 11 12 21 22 31 32 33 41 42 {
    quietly eststo region`r': areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if regionind == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
} */

* Metropolitan area
capture generate metro1910ind =metro if year==1910
capture bysort hik(year): egen metroind = max(metro1910ind)
quietly eststo not_met:          areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo in_met_centr:     areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==2 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo in_met_not_centr: areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==3 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Farm status
capture generate farm1910ind =farm if year==1910
capture bysort hik(year): egen farmind = max(farm1910ind)
quietly eststo not_farm: areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if farmind==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo farm:     areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if farmind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

/* Age category
foreach a in 1 2 3 4 5 {
    quietly eststo agecat`a': areg occscore 1.$ARE#(i.year) i.age i.sex i.us_born if cat_age == `a' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
} */

** 3.1.1 Tables

* Stata Tables
esttab men women no_child with_child race*, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Sex" "Children" "Race" "Birthplace" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 1 0 1 0) span) ///
    mlabels( ///
        "Men" "Women" ///
        "No Children" "Children" ///
        "White" "Black" ///
        "Not U.S" "Born in U.S." ///
        "Rural" "Urban" ///
        "Not Farm" "Farm" ///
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
title("Heterogeneity Analysis Using Constructed Variable Outcomes 1") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

esttab born_not_us born_in_us rural urban not_farm farm, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Sex" "Children" "Race" "Birthplace" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 1 0 1 0) span) ///
    mlabels( ///
        "Men" "Women" ///
        "No Children" "Children" ///
        "White" "Black" ///
        "Not U.S" "Born in U.S." ///
        "Rural" "Urban" ///
        "Not Farm" "Farm" ///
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
title("Heterogeneity Analysis Using Constructed Variable Outcomes 2") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Latex Table 1 - OLS REGS HET
esttab men women no_child with_child race1 race2 ///
using results/regs_het_1.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("Sex" "Children" "Race" , pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Men}" "\multicolumn{1}{c}{Women}" ///
        "\multicolumn{1}{c}{No Children}" "\multicolumn{1}{c}{Children}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Black}" ///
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
title("Heterogeneity Analysis Using Constructed Variable Outcomes 1") ///
indicate() ///
nonotes addnotes("\begin{minipage}{15cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

* Latex Table 2 - OLS REGS HET
esttab born_not_us born_in_us rural urban not_farm farm ///
using results/regs_het_2.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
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
title("Heterogeneity Analysis  Using Constructed Variable Outcomes 2") ///
indicate() ///
nonotes addnotes("\begin{minipage}{15cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

*****************************************************************************************************
** 3.2 Heterogeneity on Migration Outcomes

* Sex
quietly eststo men_migr:   areg county_ever_changed 1.$ARE#(i.year) i.age  i.us_born if sex == 0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo women_migr: areg county_ever_changed 1.$ARE#(i.year) i.age  i.us_born if sex == 1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Children
capture generate has_child1910 =1 if nchild>=1 & year==1910
capture replace has_child1910 = 0 if nchild==0 & year==1910
capture bysort hik(year): egen has_child2 = max(has_child1910)
quietly eststo no_child_migr:   areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if has_child2==0  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo with_child_migr: areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if has_child2==1  & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Race
foreach r in 1 2 {
    quietly eststo race_migr_`r': areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if race == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
} // Races other than black and white have too few observations to be useful for analysis

* Country of Birth (USA or not)
quietly eststo born_not_us_migr: areg county_ever_changed 1.$ARE#(i.year) i.age i.sex if us_born==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo born_in_us_migr:  areg county_ever_changed 1.$ARE#(i.year) i.age i.sex if us_born==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Urban Status
capture generate urbanind1910 =1 if urban ==1 & year==1910
capture replace urbanind1910 = 0 if urban ==0 & year==1910
capture bysort hik(year): egen urbanind = max(urbanind1910)
quietly eststo rural_migr: areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if urbanind==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo urban_migr: areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if urbanind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

/* Region
capture generate region1910ind =region if year==1910
capture bysort hik(year): egen regionind = max(region1910ind)
foreach r in 11 12 21 22 31 32 33 41 42 {
    quietly eststo region_migr_`r': areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if regionind == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
} */

* Metropolitan area
capture generate metro1910ind =metro if year==1910
capture bysort hik(year): egen metroind = max(metro1910ind)
quietly eststo not_met_migr:          areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo in_met_centr_migr:     areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==2 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo in_met_not_centr_migr: areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if metroind==3 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)

* Farm status
capture generate farm1910ind =farm if year==1910
capture bysort hik(year): egen farmind = max(farm1910ind)
quietly eststo not_farm_migr: areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if farmind==0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
quietly eststo farm_migr:     areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if farmind==1 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)



/* Age category
foreach a in 1 2 3 4 5 {
    quietly eststo agecat_migr_`a': areg county_ever_changed 1.$ARE#(i.year) i.age i.sex i.us_born if cat_age == `a' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
} */

** 3.2.1 Tables

* Stata Table 1
esttab men_migr women_migr no_child_migr with_child_migr race_migr_*, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Sex" "Children" "Race" "Birthplace" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 1 0 1 0) span) ///
    mlabels( ///
        "Men" "Women" ///
        "No Children" "Children" ///
        "White" "Black" ///
        "Not U.S" "Born in U.S." ///
        "Rural" "Urban" ///
        "Not Farm" "Farm" ///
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
title("Migration Heterogeneity Analysis 1") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Stata Table 2
esttab born_not_us_migr born_in_us_migr rural_migr urban_migr not_farm_migr farm_migr, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Birthplace" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 1 0 1 0) span) ///
    mlabels( ///
        "Not U.S" "Born in U.S." ///
        "Rural" "Urban" ///
        "Not Farm" "Farm" ///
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
title("Migration Heterogeneity Analysis 2") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Latex Table 1
esttab men_migr women_migr no_child_migr with_child_migr race_migr_* ///
using results/regs_het_migr_1.tex, replace /// 
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("Sex" "Children" "Race" , pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Men}" "\multicolumn{1}{c}{Women}" ///
        "\multicolumn{1}{c}{No Children}" "\multicolumn{1}{c}{Children}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Black}" ///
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
title("Migration Heterogeneity Analysis 1") ///
indicate() ///
nonotes addnotes("\begin{minipage}{15cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

* Latex Table 2
esttab born_not_us_migr born_in_us_migr rural_migr urban_migr not_farm_migr farm_migr ///
using results/regs_het_migr_2.tex, replace /// 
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
title("Migration Heterogeneity Analysis 2") ///
indicate() ///
nonotes addnotes("\begin{minipage}{15cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

** Reduced Het Migration tables

*Stata Table
esttab men_migr women_migr no_child_migr with_child_migr rural_migr urban_migr not_farm_migr farm_migr, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Sex" "Children" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 ) span) ///
    mlabels( ///
        "Men" "Women" ///
        "No Children" "Children" ///
        "Rural" "Urban" ///
        "Not Farm" "Farm" ///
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
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* LaTeX Table
esttab born_not_us_migr born_in_us_migr rural_migr urban_migr not_farm_migr farm_migr ///
using results/regs_het_migr_2.tex, replace /// 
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
title("Migration Heterogeneity Analysis 2") ///
indicate() ///
nonotes addnotes("\begin{minipage}{15cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")
