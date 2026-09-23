*** Tables and Figures: Regression Results

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

*****************************************************************************************************

*use "../Data-Census/temp_data1.dta", clear
*estimates use "../Data-Census/temp_data1.ster"

estread using "../Data-Census/temp_data3"

global ylist occscore sei presgl erscor50 edscor50 npboss50 migr
global xlist i.age i.urbanind i.sex i.race i.us_born i.has_child2

*** 1. Main Tables
** List of Main Tables
**      - Regular OLS Outcomes -- Migration Occscore Duncan Prestige NamBoydPower
**      - Heterogeneity by covars
**          - Migration -- Sex Children Urban Farm
**          - Occscore  -- Sex Children Urban Farm


** OLS Outcomes
* Stata Table
esttab ols_reg_occscore ols_reg_migr ols_reg_sei ols_reg_presgl ols_reg_npboss50, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R2" "N")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Effect of Prohibition on Workers Using Constructed Variable Outcomes 1") ///
mtitles("Migration" "Occscore" "Duncan Ind." "Prestige" "Nam-Powers-Boyd") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat() ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() /// 
indicate() /// 
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* Latex Table
esttab ols_reg_occscore ols_reg_migr ols_reg_sei ols_reg_presgl ols_reg_npboss50 ///
using results/main_ols_1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ "\multicolumn{1}{c}{@}")) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
title("Effect of Prohibition on Workers") /// 
mtitles("Occscore" "Migration" "Duncan Ind." "Prestige" "Nam-Boyd") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() /// 
indicate() ///
nonotes addnotes("\begin{minipage}{11.8cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

** Heterogeneity Outcomes

* Migration Heterogeneity
*Stata Table 1
esttab men_migr women_migr race0_migr race1_migr, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Migration 1") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table 1
esttab men_migr women_migr race0_migr race1_migr ///
using results/main_het_migr1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race", pattern(1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Migration 1") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")


*Stata Table 2
esttab not_us_migr in_us_migr urban_migr rural_migr no_child_migr w_child_migr, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Migration 2") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status"  "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "Not U.S. Born" "U.S. Born" ///
        "Urban" "Rural" ///
        "No Children" "With Children" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table 2
esttab no_farm_migr farm_migr not_us_migr in_us_migr race1_migr race2_migr ///
using results/main_het_migr2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status"  "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Not U.S. Born}" "\multicolumn{1}{c}{U.S. Born}" ///
        "\multicolumn{1}{c}{Urban}" "\multicolumn{1}{c}{Rural}" ///
        "\multicolumn{1}{c}{No Children}" "\multicolumn{1}{c}{With Children}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 2.race _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Migration 2") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

* Stata Table 3
esttab men_migr women_migr race0_migr race1_migr white_men_migr, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Migration Effect on White Males") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table 3
esttab men_migr women_migr race0_migr race1_migr white_men_migr ///
using results/main_het_migr3-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Males}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Migration Effect on White Males") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")


* Occscore Heterogeneity
*Stata Table 1
esttab men_occscore women_occscore race0_occscore race1_occscore, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Occupation Score 1") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
mgroups("Sex" "Race", pattern(1 0 1 0 1 0) span) ///
mlabels( ///
    "Male" "Female" ///
    "White" "Minority" ///
) ///
coeflabels( ///
    1.LIB_ARE#1920.year "Effect in 1920" ///
    1.LIB_ARE#1930.year "Effect in 1930" ///
    1.LIB_ARE#1940.year "Effect in 1940" ///
) ///
refcat() ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table 1
esttab men_occscore women_occscore no_child_occscore w_child_occscore rural_occscore urban_occscore ///
using results/main_het_occscore1-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race", pattern(1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Occupation Score 1") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")


*Stata Table 2
esttab not_us_occscore in_us_occscore urban_occscore rural_occscore no_child_occscore w_child_occscore, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Occupation Score 2") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "Not U.S. Born" "U.S. Born" ///
        "Urban" "Rural" ///
        "No Children" "With Children" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table 2
esttab no_farm_occscore farm_occscore  not_us_occscore in_us_occscore race1_occscore race2_occscore ///
using results/main_het_occscore2-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
        "\multicolumn{1}{c}{Urban}" "\multicolumn{1}{c}{Rural}" ///
        "\multicolumn{1}{c}{No}" "\multicolumn{1}{c}{Yes}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 2.race _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Occupation Score 2") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

* Stata Table 3
esttab men_occscore women_occscore race0_occscore race1_occscore white_men_occscore, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Occupation Effect on White Males") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("Sex" "Race", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "Male" "Female" ///
        "White" "Minority" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table 3
esttab men_occscore women_occscore race0_occscore race1_occscore white_men_occscore ///
using results/main_het_occscore3-1.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%5.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Race" " ", pattern(1 0 1 0 1 ) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{White}" "\multicolumn{1}{c}{Minority}" ///
        "\multicolumn{1}{c}{White Males}" ///
    ) ///
    coeflabels( ///
        1.LIB_ARE#1920.year "Effect in 1920" ///
        1.LIB_ARE#1930.year "Effect in 1930" ///
        1.LIB_ARE#1940.year "Effect in 1940" ///
    ) ///
    refcat() ///
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Occupation Effect on White Males") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

/*
**********************************************************************************************

*** 1. Appendix Tables
** List of Main Tables
**      - ARE Test Tables -- in other do file
**      - Heterogeneity for other outcomes (Duncan Prestige NamBoydPower)
**          - Duncan -- Sex Children Urban Farm
**          - Prestige  -- Sex Children Urban Farm
**          - NamBoydPower  -- Sex Children Urban Farm

* Duncan Heterogeneity
*Stata Table - Duncan
esttab men_sei women_sei no_child_sei w_child_sei rural_sei urban_sei no_farm_sei farm_sei, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Sex" "Children" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 ) span) ///
    mlabels( ///
        "Male" "Female" ///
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
title("Heterogeneity within Effect of Prohibition on Duncan Index") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table - Duncan
esttab men_sei women_sei no_child_sei w_child_sei rural_sei urban_sei no_farm_sei farm_sei ///
using results/app_het_duncan.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Children" "Urban Stat." "Farm Stat." , pattern(1 0 1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{No Children}" "\multicolumn{1}{c}{Children}" ///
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
title("Heterogeneity within Effect of Prohibition on Duncan Index") ///
indicate() ///
nonotes addnotes("\begin{minipage}{13cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

* Prestige Heterogeneity
*Stata Table - Prestige
esttab men_presgl women_presgl no_child_presgl w_child_presgl rural_presgl urban_presgl no_farm_presgl farm_presgl, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Sex" "Children" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 ) span) ///
    mlabels( ///
        "Male" "Female" ///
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
title("Heterogeneity within Effect of Prohibition on Prestige Index") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table - Prestige
esttab men_presgl women_presgl no_child_presgl w_child_presgl rural_presgl urban_presgl no_farm_presgl farm_presgl ///
using results/app_het_prestige.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(20) modelwidth(10) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Children" "Urban Stat." "Farm Stat." , pattern(1 0 1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{No Children}" "\multicolumn{1}{c}{Children}" ///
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
title("Heterogeneity within Effect of Prohibition on Prestige Index") ///
indicate() ///
nonotes addnotes("\begin{minipage}{13cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

* Nam-Boyd Heterogeneity
*Stata Table - Nam-Boyd
esttab men_npboss50 women_npboss50 no_child_npboss50 w_child_npboss50 rural_npboss50 urban_npboss50 no_farm_npboss50 farm_npboss50, ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
cell("b(fmt(%6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.3fc %6.2f))") /// 
    mgroups("Sex" "Children" "Urban Status" "Farm Status", pattern(1 0 1 0 1 0 1 0 ) span) ///
    mlabels( ///
        "Male" "Female" ///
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
title("Heterogeneity within Effect of Prohibition on Prestige Index") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
indicate() ///
nonotes addnotes("Notes:Observations are grouped if their count in 1910 is less than the column name. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* LaTeX Table - Nam-Boyd
esttab men_npboss50 women_npboss50 no_child_npboss50 w_child_npboss50 rural_npboss50 urban_npboss50 no_farm_npboss50 farm_npboss50 ///
using results/app_het_nam.tex, replace /// 
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
varwidth(10) modelwidth(8) alignment(D{.}{.}{2.3}) /// 
nonumber nostar nodepvars booktabs noobs /// 
    mgroups( "Sex" "Children" "Urban Stat." "Farm Stat." , pattern(1 0 1 0 1 0 1 0) span prefix(\multicolumn{@span}{c}{)suffix(}) erepeat(\cmidrule(lr){@span})) ///
    mlabels( ///
        "\multicolumn{1}{c}{Male}" "\multicolumn{1}{c}{Female}" ///
        "\multicolumn{1}{c}{No Children}" "\multicolumn{1}{c}{Children}" ///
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
title("Heterogeneity within Effect of Prohibition on Nam-Boyd Index") ///
indicate() ///
nonotes addnotes("\begin{minipage}{13cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")
