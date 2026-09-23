*** Tables and Figures: Regression Results

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

****************************************************************************************************

*use "../Data-Census/temp_data1.dta", clear
*estimates use "../Data-Census/temp_data1.ster"

estread using "../Data-Census/temp_data4"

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
**      - Regular OLS Outcomes 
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

* ATE Outcome Table
*   - Occscore, Migration, Duncan, Prestige, NamBoydPower 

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
nonotes addnotes("\begin{minipage}{12.2cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")


** Heterogeneity by covars

* Het on:
*   - Sex, Race, White Male

* Stata Table - Migration - Sex, Race, White Male
esttab men_migr women_migr race0_migr race1_migr white_men_migr, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Migration 1") ///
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
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* Latex Table - Migration - Sex, Race, White Male
esttab men_migr women_migr race0_migr race1_migr white_men_migr ///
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
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Migration 1") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")


* Stata Table - Occscore - Sex, Race, White Male
esttab men_occscore women_occscore race0_occscore race1_occscore white_men_occscore, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Occscore 1") ///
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
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
indicate() ///
nonotes addnotes("Notes: p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau - Census Years 1910-1940.")

* Latex Table - Occscore - Sex, Race, White Male
esttab men_occscore women_occscore race0_occscore race1_occscore white_men_occscore ///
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
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Occscore 1") ///
indicate() ///
nonotes addnotes("\begin{minipage}{11.4cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")

* Het on:
*   - U.S. Born, Urban Status, Children

* Stata Table - Migration - U.S. Born, Urban Status, Children
esttab not_us_migr in_us_migr rural_migr urban_migr no_child_migr w_child_migr, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Migration 2") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "No" "Yes" ///
        "No" "Yes" ///
        "no" "Yes" ///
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

* Latex Table - Migration - Sex, Race, White Male
esttab not_us_migr in_us_migr rural_migr urban_migr no_child_migr w_child_migr ///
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
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Migration 2") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")


* Stata Table - Occscore - U.S. Born, Urban Status, Children
esttab not_us_occscore in_us_occscore rural_occscore urban_occscore no_child_occscore w_child_occscore, ///
nodepvars nostar obslast noomitted varwidth(20) alignment(r) ///
title("Heterogeneity within Effect of Prohibition on Occscore 2") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
cell("b(fmt(%6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4fc %6.4f)) p(par fmt(%5.4fc))") /// 
    mgroups("U.S. Born" "Urban Status" "Children", pattern(1 0 1 0 1 0) span) ///
    mlabels( ///
        "No" "Yes" ///
        "No" "Yes" ///
        "no" "Yes" ///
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

* Latex Table - Occscore - Sex, Race, White Male
esttab not_us_occscore in_us_occscore rural_occscore urban_occscore no_child_occscore w_child_occscore ///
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
    drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
    order() ///
    collabels(none) ///
title("Heterogeneity within Effect of Prohibition on Occscore 2") ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.5cm} \footnotesize \vspace{2pt} \emph{Notes:}~$\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau - Census Years 1910-1940. \end{minipage}")
