*** Tables and Figures: Robustness For the Appendix

capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"
capture cd "C:\Users\pdeb\Hunter College Dropbox\Partha Deb\AK_Thesis\Analysis_Census"

use "../Data-Census/temp_data_35-2.dta", clear 
*use "E:\c-data\data-backup\data_panel_33_noARE.dta", clear

************************************************************************************

/*--------------

1. ARE robustness Liberal
2. ARE robustness Conservative

--------------*/

************************************************************************************


* Preamble
do "preamble.do"

* Globals
do "globals.do"

************************************************************************************

*** 1. ARE robustness Liberal definition

foreach num of numlist 5 20 30 40 50 60 70 80 90 100 {
    quietly eststo lib`num': areg occscore 1.LIB_ARE#(i.year) $xlist if year >1910 & lib_areocccount >= `num', absorb(county_1910) vce(cluster county_1910)
}

* Stata Table Whole - Liberal
esttab lib*, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing - Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Latex Table Whole - Liberal
esttab lib* using results/robust_liberal.tex, replace ///
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$")) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(ccc{.}{.}{-1}) ///
title("Rare Occupations Drop Testing - Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels(1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes(\begin{minipage}{13cm} \footnotesize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage})

* Stata Table Split 1 - Liberal
esttab lib5 lib20 lib30 lib40 lib50, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 1 - Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Stata Table Split 2 - Liberal
esttab lib60 lib70 lib80 lib90 lib100, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 2 - Liberal ARE Definition") ///
mtitles("Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Latex Table Split 1 - Liberal
esttab lib5 lib20 lib30 lib40 lib50 ///
using results/robust_liberal_split_1.tex, replace ///
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 1 - Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels(1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.2cm} \footnotesize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

* Latex Table Split 2 - Liberal
esttab lib60 lib70 lib80 lib90 lib100 ///
using results/robust_liberal_split_2.tex, replace ///
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 2 - Liberal ARE Definition") ///
mtitles("Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels(1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.6cm} \footnotesize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")


****************************************************************************

*** 2. ARE robustness Conservative definition

foreach num of numlist 5 20 30 40 50 60 70 80 90 100 {
    quietly eststo con`num': areg occscore 1.CON_ARE#(i.year) $xlist if year >1910 & con_areocccount >= `num', absorb(county_1910) vce(cluster county_1910)
}

* Stata Table Whole - Conservative 
esttab con*, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing - Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Latex Table Whole - Conservative 
esttab con* using results/robust_conservative.tex, replace ///
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$")) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(ccc{.}{.}{-1}) ///
title("Rare Occupations Drop Testing - Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes(\begin{minipage}{13cm} \footnotesize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage})

* Stata Table Split 1 - Conservative 
esttab con5 con20 con30 con40 con50, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 1 - Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Stata Table Split 2 - Conservative 
esttab con60 con70 con80 con90 con100, ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 2 - Conservative ARE Definition") ///
mtitles("Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. p-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included. Source: United States Census Bureau")

* Latex Table Split 1 - Conservative 
esttab con5 con20 con30 con40 con50 ///
using results/robust_conservative_split_1.tex, replace ///
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(4) p(4) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 1 - Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.3cm} \footnotesize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")

* Latex Table Split 2 - Conservative 
esttab con60 con70 con80 con90 con100 ///
using results/robust_conservative_split_2.tex, replace ///
prehead("\begin{table}[htbp]\centering\footnotesize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(4) p(4) stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 2 - Conservative ARE Definition") ///
mtitles("Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
drop(*.age *.urbanind *.sex *.racei *.us_born *.has_child2 _cons) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{12.8cm} \footnotesize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Fixed effects for Age, Sex, County, and Birthplace included.\\ \emph{Source:}~United States Census Bureau. \end{minipage}")
