*** Tables and Figures: Regression Results

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

****************************************************************************************************

*use "../Data-Census/temp_data1.dta", clear
*estimates use "../Data-Census/temp_data1.ster"

estread using "../Data-Census/temp_data5"

macro drop _all

* Global variables for regression loops

global ARE LIB_ARE // choice definition for ARE variable
global areocccount lib_areocccount // choice definition for occupation count variable
global arenumber = 5 // used for dropping outlier occupations with less than 5 people

global ylist occscore sei presgl erscor50 edscor50 npboss50 migr // Outcomes of interest
global xlist us_born cat_age marstn_1910 urbanind_1910 racei sex has_child_1910 // Covariates for regression

macro list ylist xlist arenumber areocccount ARE

*** 1. Main Tables
** List of Main Tables
**      - Regular OLS Outcomes 
**          - Migration Occscore Duncan Prestige NamBoydPower 
**      - Heterogeneity by covars
**          - Migration 
**              - Sex, Race, White Male 
**              - U.S. Born, Urban Status, Children
**          - Occscore  
**              - Sex, Race, White Male
**              - U.S. Born, Urban Status, Children

*** 2. Robustness Tables
** List of Robustness Tables
**      - Outcomes for Heterogeneity Analysis
**          - Duncan Prestige NamBoydPower
**      - Heterogeneity by covars
**          - Duncan
**              - Sex, Race, White Male 
**              - U.S. Born, Urban Status, Children
**          - Prestige  
**              - Sex, Race, White Male
**              - U.S. Born, Urban Status, Children
**          - NamBoydPower  
**              - Sex, Race, White Male
**              - U.S. Born, Urban Status, Children


****************************************************************************************************

*** 1. Main Tables

** Regular OLS Outcomes
* ATE Table
*   - Occscore, Migration, Duncan, Prestige, NamBoydPower 

* Stata Table
esttab ols_reg_occscore ols_reg_sei ols_reg_presgl ols_reg_npboss50 ols_reg_migr, ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2" "N")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Estimated Effects of Prohibition on Workers in ARE") ///
mtitles("Occscore" "Duncan Ind." "Prestige" "Nam-Powers-Boyd" "Migration") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat() ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() /// 
indicate() /// 
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table
esttab ols_reg_occscore ols_reg_sei ols_reg_presgl ols_reg_npboss50 ols_reg_migr ///
using results/main_ols_1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
title("Estimated Effects of Prohibition on Workers in ARE") /// 
mtitles("Occscore" "Duncan Ind." "Prestige" "Nam-Boyd" "Migration") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() /// 
indicate() ///
nonotes addnotes("\begin{minipage}{12.2cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table Outout into thesis
esttab ols_reg_occscore ols_reg_sei ols_reg_presgl ols_reg_npboss50 ols_reg_migr ///
using ../Tex_files/Thesis_KM/results/main_ols_1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
title("Estimated Effects of Prohibition on Workers in ARE") /// 
mtitles("Occscore" "Duncan Ind." "Prestige" "Nam-Boyd" "Migration") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() /// 
indicate() ///
nonotes addnotes("\begin{minipage}{11cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")


** Heterogeneity by covars
* Heterogeneity by:
*   - Sex, Race, White Male

* Stata Table - Migration - Sex, Race, White Male
esttab migr_sex_0 migr_sex_1 migr_racei_0 migr_racei_1 white_men_migr, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Migration by Sex and Race") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race" " ", pattern(1 0 1 0 1) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
        "White Men" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Migration - Sex, Race, White Male
esttab migr_sex_0 migr_sex_1 migr_racei_0 migr_racei_1 white_men_migr ///
using results/main_het_migr1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Migration by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Migration - Sex, Race, White Male
esttab migr_sex_0 migr_sex_1 migr_racei_0 migr_racei_1 white_men_migr ///
using ../Tex_files/Thesis_KM/results/main_het_migr1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Migration by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")


****

* Stata Table - Occscore - Sex, Race, White Male
esttab occscore_sex_0 occscore_sex_1 occscore_racei_0 occscore_racei_1 white_men_occscore, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Occscore by Sex and Race") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race" " ", pattern(1 0 1 0 1) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
        "White Men" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Occscore - Sex, Race, White Male
esttab occscore_sex_0 occscore_sex_1 occscore_racei_0 occscore_racei_1 white_men_occscore ///
using results/main_het_occscore1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Occscore by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Occscore - Sex, Race, White Male
esttab occscore_sex_0 occscore_sex_1 occscore_racei_0 occscore_racei_1 white_men_occscore ///
using ../Tex_files/Thesis_KM/results/main_het_occscore1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Occscore by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")


* Heterogeneity by:
*   - U.S. Born, Urban Status, Children

* Stata Table - Migration - U.S. Born, Urban Status, Children
esttab migr_us_born_0 migr_us_born_1 migr_urbanind_1910_0 migr_urbanind_1910_1 migr_has_child_1910_0 migr_has_child_1910_1, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Migration by U.S. Born, Urban Status, and Children") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "No" "Yes" ///
        "No" "Yes" ///
        "No" "Yes" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Migration - Sex, Race, White Male
esttab migr_us_born_0 migr_us_born_1 migr_urbanind_1910_0 migr_urbanind_1910_1 migr_has_child_1910_0 migr_has_child_1910_1 ///
using results/main_het_migr2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Migration by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Migration - Sex, Race, White Male
esttab migr_us_born_0 migr_us_born_1 migr_urbanind_1910_0 migr_urbanind_1910_1 migr_has_child_1910_0 migr_has_child_1910_1 ///
using ../Tex_files/Thesis_KM/results/main_het_migr2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Migration by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")


* Stata Table - Occscore - U.S. Born, Urban Status, Children
esttab occscore_us_born_0 occscore_us_born_1 occscore_urbanind_1910_0 occscore_urbanind_1910_1 occscore_has_child_1910_0 occscore_has_child_1910_1, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Occscore by U.S. Born, Urban Status, and Children") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "No" "Yes" ///
        "No" "Yes" ///
        "No" "Yes" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Occscore - U.S. Born, Urban Status, Children
esttab occscore_us_born_0 occscore_us_born_1 occscore_urbanind_1910_0 occscore_urbanind_1910_1 occscore_has_child_1910_0 occscore_has_child_1910_1 ///
using results/main_het_occscore2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Occscore by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Occscore - U.S. Born, Urban Status, Children
esttab occscore_us_born_0 occscore_us_born_1 occscore_urbanind_1910_0 occscore_urbanind_1910_1 occscore_has_child_1910_0 occscore_has_child_1910_1 ///
using ../Tex_files/Thesis_KM/results/main_het_occscore2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Occscore by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")

**************************************************************************************************

*** 2. Robustness Tables
** Outcomes for Heterogeneity Analysis
**      - Duncan Prestige NamBoydPower

**  Heterogeneity Analysis: Sex, Race, White Male 

* Duncan SEI
* Stata Table - Duncan SEI - Sex, Race, White Male
esttab sei_sex_* sei_racei_* white_men_sei, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Duncan SEI by Sex and Race") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race" " ", pattern(1 0 1 0 1) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
        "White Men" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Duncan SEI - Sex, Race, White Male
esttab sei_sex_* sei_racei_* white_men_sei ///
using results/main_het_sei1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Duncan Index by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Duncan SEI - Sex, Race, White Male
esttab sei_sex_* sei_racei_* white_men_sei ///
using ../Tex_files/Thesis_KM/results/main_het_sei1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Duncan Index by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")

* Prestige
* Stata Table - Prestige - Sex, Race, White Male
esttab presgl_sex_* presgl_racei_* white_men_presgl, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Prestige by Sex and Race") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race" " ", pattern(1 0 1 0 1) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
        "White Men" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Prestige - Sex, Race, White Male
esttab presgl_sex_* presgl_racei_* white_men_presgl ///
using results/main_het_prestige1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Prestige by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Prestige - Sex, Race, White Male
esttab presgl_sex_* presgl_racei_* white_men_presgl ///
using ../Tex_files/Thesis_KM/results/main_het_prestige1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Prestige by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")


* Nam-Boyd-Power
* Stata Table - Nam-Boyd-Power - Sex, Race, White Male
esttab npboss50_sex_* npboss50_racei_* white_men_npboss50, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Nam-Boyd-Power by Sex and Race") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race" " ", pattern(1 0 1 0 1) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
        "White Men" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Nam-Boyd-Power - Sex, Race, White Male
esttab npboss50_sex_* npboss50_racei_* white_men_npboss50 ///
using results/main_het_namboydpower1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Nam-Boyd-Power by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Nam-Boyd-Power - Sex, Race, White Male
esttab npboss50_sex_* npboss50_racei_* white_men_npboss50 ///
using ../Tex_files/Thesis_KM/results/main_het_namboydpower1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Men}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Nam-Boyd-Power by Sex and Race") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")


**      - U.S. Born, Urban Status, Children

* Duncan SEI
* Stata Table - Duncan SEI - U.S. Born, Urban Status, Children
esttab sei_us_born_* sei_urbanind_* sei_has_child_1910_*, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Duncan Index by U.S. Born, Urban Status, and Children") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "No" "Yes" ///
        "No" "Yes" ///
        "No" "Yes" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Duncan SEI - U.S. Born, Urban Status, Children
esttab sei_us_born_* sei_urbanind_* sei_has_child_1910_* ///
using results/main_het_sei2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Duncan Index by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Duncan SEI - U.S. Born, Urban Status, Children
esttab sei_us_born_* sei_urbanind_* sei_has_child_1910_* ///
using ../Tex_files/Thesis_KM/results/main_het_sei2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Duncan Index by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")

* Prestige
* Stata Table - Prestige - U.S. Born, Urban Status, Children
esttab presgl_us_born_* presgl_urbanind_* presgl_has_child_1910_*, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Prestige by U.S. Born, Urban Status, and Children") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "No" "Yes" ///
        "No" "Yes" ///
        "No" "Yes" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Prestige - U.S. Born, Urban Status, Children
esttab presgl_us_born_* presgl_urbanind_* presgl_has_child_1910_* ///
using results/main_het_prestige2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Prestige by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Prestige - U.S. Born, Urban Status, Children
esttab presgl_us_born_* presgl_urbanind_* presgl_has_child_1910_* ///
using ../Tex_files/Thesis_KM/results/main_het_prestige2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Prestige by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")


* Nam-Boyd-Power
* Stata Table - Nam-Boyd-Power - U.S. Born, Urban Status
esttab npboss50_us_born_* npboss50_urbanind_* npboss50_has_child_1910_*, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Estimated Effects of Prohibition on Nam-Boyd-Power by U.S. Born, Urban Status, and Children") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "No" "Yes" ///
        "No" "Yes" ///
        "No" "Yes" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level.")

/*
* Latex Table - Nam-Boyd-Power - U.S. Born, Urban Status, Children
esttab npboss50_us_born_* npboss50_urbanind_* npboss50_has_child_1910_* ///
using results/main_het_namboydpower2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Nam-Boyd-Power by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")
*/

* Latex Table - Nam-Boyd-Power - U.S. Born, Urban Status, Children
esttab npboss50_us_born_* npboss50_urbanind_* npboss50_has_child_1910_* ///
using ../Tex_files/Thesis_KM/results/main_het_namboydpower2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
    order() ///
    collabels(none) ///
title("Estimated Effects of Prohibition on Nam-Boyd-Power by U.S. Born, Urban Status, and Children") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \scriptsize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. \end{minipage}")