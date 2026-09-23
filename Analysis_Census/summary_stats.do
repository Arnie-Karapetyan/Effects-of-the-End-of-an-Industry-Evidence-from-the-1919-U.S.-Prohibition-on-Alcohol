*** Summary Statistics table

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

use "../Data-Census/temp_data_35-2.dta", clear

********************************************************************************************************************
/*
capture drop ARE
capture drop areocccount
capture drop lib_areocccount
generate lib_eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen LIB_ARE = max(lib_eligible_alc_1910)
drop lib_eligible_alc_1910
label variable LIB_ARE "alchohol related employment - liberal"
egen lib_areocccount = sum(LIB_ARE & year==1910), by(occ1950)

generate county_changed = (ucounty != county_1910) if !missing(ucounty) & !missing(county_1910)
replace county_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen county_ever_changed = max(county_changed)

global arenumber = 5

*us_born cat_age marstn_1910 urbanind_1910 sizepl_1910 racei sex has_child_1910


tabulate sex, generate(sexc)
tabulate race, generate(racec)
tabulate marstn, generate(marstnc)
tabulate us_born, generate(us_bornc)
tabulate marstn_1910, generate(marstn_1910c)
tabulate urbanind_1910, generate(urbanindc)
generate raceother = racec2 + racec3 + racec4 + racec5 + racec6 

bysort hik(year): gen age1910 = age if year==1910
recode age (min/25 = 1 "<=25")  ///
             (26/30 = 2 "26-30")    ///
             (31/35 = 3 "31-35")    ///
             (36/40 = 4 "36-40")    ///
             (41/45 = 5 "41-45")    ///
             (46/50 = 6 "46-50")    ///
             (51/55 = 7 "51-55")    ///
             (56/max = 8 "56+") ///
             , gen(cat_agen)
tabulate cat_agen, generate(agenc)

* Urban indicator
generate urbanind1910 =1 if urban ==1 & year==1910
replace urbanind1910 = 0 if urban ==0 & year==1910
bysort hik(year): egen urbanind = max(urbanind1910)
tabulate urbanind, generate(urbanindc)

* Children indicator
generate has_child1910 =1 if nchild>=1 & year==1910
replace has_child1910 = 0 if nchild==0 & year==1910
bysort hik(year): egen has_child2 = max(has_child1910)
tabulate has_child2, generate(has_child2c)

* Race indicator
generate racei = 0 if race ==1
replace racei = 1 if race != 1
*/


* Preamble
*do "preamble.do" // defines covariates for heterogeneity & variable lists for regression

*us_born cat_age marstn_1910 urbanind_1910 sizepl_1910 racei sex has_child_1910

global ARE LIB_ARE // choice definition for ARE variable
global areocccount lib_areocccount // choice definition for occupation count variable
global arenumber = 5 // used for dropping outlier occupations with less than 5 people

global ylist occscore sei presgl erscor50 edscor50 npboss50 migr // Outcomes of interest
global xlist us_born cat_age marstn_1910 urbanind_1910 racei sex has_child_1910 // Covariates for regression





generate lib_eligible_alc_1910 = year == 1910 & (inlist(ind1950, 688, 418) | inlist(occ1950,750))
bysort hik (year): egen LIB_ARE = max(lib_eligible_alc_1910)
drop lib_eligible_alc_1910
label variable LIB_ARE "alchohol related employment - liberal"
egen lib_areocccount = sum(LIB_ARE & year==1910), by(occ1950)

*bysort hik(year): gen age1910 = age if year==1910
recode age (min/25 = 1 "<=25")  ///
             (26/30 = 2 "26-30")    ///
             (31/35 = 3 "31-35")    ///
             (36/40 = 4 "36-40")    ///
             (41/45 = 5 "41-45")    ///
             (46/50 = 6 "46-50")    ///
             (51/55 = 7 "51-55")    ///
             (56/max = 8 "56+") ///
             , gen(cat_agen)

* Race indicator
generate racei = 0 if race ==1
replace racei = 1 if race != 1

generate has_child =.
replace has_child = 1 if nchild >0
replace has_child = 0 if nchild ==0

* Checking the probability of relocation - COUNTY
generate county_changed = (ucounty != county_1910) if !missing(ucounty) & !missing(county_1910)
replace county_changed = 0 if year == 1910  // by definition, no change in 1910
bysort hik: egen migr = max(county_changed)


foreach x in us_born cat_agen marstn urban racei sex has_child {
    tabulate `x', generate(`x'c)
}

*us_born cat_age marstn_1910 urbanind_1910 sizepl_1910 racei sex has_child_1910
vl clear

vl create sumvars1 = (us_bornc2 cat_agenc* urbanc2 raceic1 sexc1 marstnc* has_childc2)
vl create depvars1 = (occscore sei presgl npboss50 migr)

/*
generate treat_time = inlist(year, 1920, 1930)
generate treat_post = (year == 1940)
generate treat_poste_time = inlist(year, 1920, 1930, 1940)
*/

* Initialize esttab to store results
eststo clear

* Pre-Period: 1910
eststo baseline_preperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_poste_time==0 & LIB_ARE == 0 & lib_areocccount>=$arenumber
eststo ARE_preperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_poste_time==0 & LIB_ARE == 1 & lib_areocccount>=$arenumber

* Prohibition Period: 1920, 1930
eststo baseline_prohibition: quietly estpost summarize $sumvars1 $depvars1 if treat_time==1 & LIB_ARE == 0 & lib_areocccount>=$arenumber
eststo ARE_prohibition: quietly estpost summarize $sumvars1 $depvars1 if treat_time==1 & LIB_ARE == 1 & lib_areocccount>=$arenumber

* Post-Prohibition repeal: 1940
eststo baseline_postperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_post==1 & LIB_ARE == 0 & lib_areocccount>=$arenumber
eststo ARE_postperiod: quietly estpost summarize $sumvars1 $depvars1 if treat_post==1 & LIB_ARE == 1 & lib_areocccount>=$arenumber

******************************************************************************************************

* Stata Summary Table
esttab baseline_preperiod ARE_preperiod baseline_prohibition ARE_prohibition baseline_postperiod ARE_postperiod, ///
varwidth(25) modelwidth(10) /// 
nonumber nostar nodepvars noobs nomtitles /// 
cell("mean(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3f %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2fc))") /// 
    mgroups("Pre-Prohibition" "Prohibition" "Post-Prohibition", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "Control" "ARE" ///
        "Control" "ARE" ///
        "Control" "ARE" ///
    ) ///
    coeflabel( ///
        urbanc2 ". Urban" ///
        sexc1 ". Male" ///
        raceic1 ". White" ///
        has_childc2  ". Has Children" ///
        cat_agenc1 ". <26" cat_agenc2 ". 26-30" cat_agenc3 ". 31-35" cat_agenc4 ". 36-40" cat_agenc5 ". 41-45" cat_agenc6 ". 46-50" cat_agenc7 ". 51-55" cat_agenc8 ". 56+" ///
        marstnc1 ". Married" marstnc2 ". Separated" marstnc3 ". Divorced" marstnc4 ". Widowed" marstnc5 ". Never Married/Single" ///
        us_bornc2 ". Born in United States" ///
        migr ". Migration Indicator" ///
        occscore ". Occupation Score" ///
        sei ". Duncan Index" ///
        presgl ". Prestige Score" ///§
        npboss50 ". Nam-Powers-Boyd Score" ///
    ) ///
    refcat( ///§
        us_bornc2 "Covariates" ///
        cat_agenc1 "Age" ///
        marstnc1 "Marital Status" ///
        occscore "Dependant Variables" ///
        , nolabel ///
    ) ///
    drop( ///
    ) ///
    collabels(none) ///
    order(us_bornc2 raceic1 sexc1 urbanc2 has_childc2 cat_agenc* marstnc* occscore sei presgl npboss50 migr) ///
title("Summary Statistics") ///
stats(N, label("N") fmt(%9.0fc)) ///
nonotes addnotes("Notes: Displays the means of the covariates and outcomes. The periods are Pre-Prohibition in 1910, Prohibition from 1920-1930, and Post-Prohibition in 1940. People counted as having alcohol related employment (ARE) are the treatment group. Source: U.S. Census Bureau, 1910-1940.")

s
* Latex Summary Table
esttab baseline_preperiod ARE_preperiod baseline_prohibition ARE_prohibition baseline_postperiod ARE_postperiod /// 
using results/Summ_Stats9.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
varwidth(10) modelwidth(5) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs nomtitles /// 
cell("mean(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3f %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2fc))") /// 
    mlabels( ///
        "\multicolumn{1}{c}{Control}" "\multicolumn{1}{c}{ARE}" ///
        "\multicolumn{1}{c}{Control}" "\multicolumn{1}{c}{ARE}" ///
        "\multicolumn{1}{c}{Control}" "\multicolumn{1}{c}{ARE}" ///
    ) ///
    coeflabel( ///
        urbanc2 "\hspace{10pt} Urban" ///
        sexc1 "\hspace{10pt} Male" ///
        raceic1 "\hspace{10pt} White" ///
        has_childc2 "\hspace{10pt} Has Children" ///
        cat_agenc1 "\hspace{10pt} <26" cat_agenc2 "\hspace{10pt} 26-30" cat_agenc3 "\hspace{10pt} 31-35" cat_agenc4 "\hspace{10pt} 36-40" cat_agenc5 "\hspace{10pt} 41-45" cat_agenc6 "\hspace{10pt} 46-50" cat_agenc7 "\hspace{10pt} 51-55" cat_agenc8 "\hspace{10pt} 56+" ///
        marstnc1 "\hspace{10pt} Married" marstnc2 "\hspace{10pt} Separated" marstnc3 "\hspace{10pt} Divorced" marstnc4 "\hspace{10pt} Widowed" marstnc5 "\hspace{10pt} Never Married/Single" ///
        us_bornc2 "\hspace{10pt} Born in United States" ///
        migr "\hspace{10pt} Migration Indicator" ///
        occscore "\hspace{10pt} Occupation Score" ///
        sei "\hspace{10pt} Duncan Index" ///
        presgl "\hspace{10pt} Prestige Score" ///
        erscor50 "\hspace{10pt} Earning Score" ///
        edscor50 "\hspace{10pt} Education Score" ///
        npboss50 "\hspace{10pt} Nam-Powers-Boyd Score" ///
    ) ///
    refcat( ///
        us_bornc2 "\textit{Covariates}" ///
        cat_agenc1 "\textit{Age}" ///
        marstnc1 "\textit{Marital Status}" ///
        occscore "\textit{Dependant Variables}" ///
        , nolabel ///
    ) ///
    drop( ///
    ) ///
    order(us_bornc2 raceic1 sexc1 urbanc2 has_childc2 cat_agenc* marstnc* occscore sei presgl npboss50 migr) ///
    collabels(none) ///
    mgroups("Pre-Prohibition" "Prohibition" "Post-Prohibition", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
title("Summary Statistics") ///
stats(N, label("$\mathnormal{N}$") fmt(%9.0fc) layout("\multicolumn{1}{c}{@}")) ///
nonotes addnotes(\begin{minipage}{14cm} \footnotesize \vspace{2pt} \emph{Notes:}~Displays the means of the covariates and outcomes. The periods are Pre-Prohibition in 1910, Prohibition from 1920-1930, and Post-Prohibition in 1940. People counted as having alcohol-related employment (ARE) are the treatment group.\\ \emph{Source:}~U.S. Census Bureau, 1910-1940. \end{minipage})

