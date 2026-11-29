*** Tables and Figures: Robustness For the Appendix

estread using "../Data-Census/ARE_robustness_results"

************************************************************************************

/*--------------

1. ARE robustness Liberal
2. ARE robustness Conservative

--------------*/

************************************************************************************

*** 1. Tables for ARE robustness Liberal definition


* Stata Table Whole - Liberal
esttab lib*, ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing -- Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included. Source: U.S. Census, 1910-1940.")


* Latex Table Whole - Liberal
esttab lib* using ../Tex_files/results/robust_liberal.tex, replace ///
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$")) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(ccc{.}{.}{-1}) ///
title("Rare Occupations Drop Testing -- Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels(1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{13cm} \scriptsize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included.\\ \emph{Source:}~U.S. Census, 1910-1940. \end{minipage}")

* Stata Table Split 1 - Liberal
esttab lib5 lib20 lib30 lib40 lib50, ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 1 -- Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included. Source: U.S. Census, 1910-1940")

* Stata Table Split 2 - Liberal
esttab lib60 lib70 lib80 lib90 lib100, ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 2 -- Liberal ARE Definition") ///
mtitles("Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included. Source: U.S. Census, 1910-1940")

* Latex Table Split 1 - Liberal
esttab lib5 lib20 lib30 lib40 lib50 ///
using ../Tex_files/results/robust_liberal_split_1.tex, replace ///
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ////
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 1 -- Liberal ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels(1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{10.7cm} \scriptsize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included.\\ \emph{Source:}~U.S. Census, 1910-1940. \end{minipage}")

* Latex Table Split 2 - Liberal
esttab lib60 lib70 lib80 lib90 lib100 ///
using ../Tex_files/results/robust_liberal_split_2.tex, replace ///
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 2 -- Liberal ARE Definition") ///
mtitles("Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels(1.LIB_ARE#1920.year "Effect in 1920" 1.LIB_ARE#1930.year "Effect in 1930" 1.LIB_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.LIB_ARE#1920.year 1.LIB_ARE#1930.year 1.LIB_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{11cm} \scriptsize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included.\\ \emph{Source:}~U.S. Census, 1910-1940. \end{minipage}")


****************************************************************************

*** 2. Tables for ARE robustness Conservative definition

* Stata Table Whole - Conservative 
esttab con*, ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing -- Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.CON_ARE#1920.year 1.CON_ARE#1930.year 1.CON_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. P-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included. U.S. Census, 1910-1940.")

* Latex Table Whole - Conservative 
esttab con* using ../Tex_files/results/robust_conservative.tex, replace ///
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$")) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(ccc{.}{.}{-1}) ///
title("Rare Occupations Drop Testing -- Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50" "Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.CON_ARE#1920.year 1.CON_ARE#1930.year 1.CON_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{13cm} \scriptsize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included.\\ \emph{Source:}~U.S. Census, 1910-1940. \end{minipage}")

* Stata Table Split 1 - Conservative 
esttab con5 con20 con30 con40 con50, ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 1 -- Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.CON_ARE#1920.year 1.CON_ARE#1930.year 1.CON_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. p-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included. Source: U.S. Census, 1910-1940.")

* Stata Table Split 2 - Conservative 
esttab con60 con70 con80 con90 con100, ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("R-squared" "Observations")) ///
nodepvars nostar obslast noomitted varwidth(24) alignment(r) ///
title("Rare Occupations Drop Testing 2 -- Conservative ARE Definition") ///
mtitles("Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.CON_ARE#1920.year 1.CON_ARE#1930.year 1.CON_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("Notes:The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. p-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included. Source: U.S. Census, 1910-1940.")

* Latex Table Split 1 - Conservative 
esttab con5 con20 con30 con40 con50 ///
using ../Tex_files/results/robust_conservative_split_1.tex, replace ///
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(3) p(3) ///
stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 1 -- Conservative ARE Definition") ///
mtitles("Drop < 5" "Drop < 20" "Drop < 30" "Drop < 40" "Drop < 50") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.CON_ARE#1920.year 1.CON_ARE#1930.year 1.CON_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{10.7cm} \scriptsize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included.\\ \emph{Source:}~U.S. Census, 1910-1940. \end{minipage}")

* Latex Table Split 2 - Conservative 
esttab con60 con70 con80 con90 con100 ///
using ../Tex_files/results/robust_conservative_split_2.tex, replace ///
prehead("\begin{table}[htbp]\centering\scriptsize \caption{@title} \label{@title} \begin{tabular}{l*{8}{D{.}{.}{2.3}}} \toprule") ///
b(3) p(3) stats(r2 N, fmt(%4.3f %9.0fc) labels("$\mathnormal{R^2}$" "$\mathnormal{N}$") layout(@ \multicolumn{1}{c}{@})) ///
nodepvars nostar obslast noomitted booktabs varwidth(24) alignment(D{.}{.}{2.3}) ///
title("Rare Occupations Drop Testing 2 -- Conservative ARE Definition") ///
mtitles("Drop < 60" "Drop < 70" "Drop < 80" "Drop < 90" "Drop < 100") ///
coeflabels( 1.CON_ARE#1920.year "Effect in 1920" 1.CON_ARE#1930.year "Effect in 1930" 1.CON_ARE#1940.year "Effect in 1940") ///
refcat( .age, nolabel) ///
keep(1.CON_ARE#1920.year 1.CON_ARE#1930.year 1.CON_ARE#1940.year) ///
order() ///
indicate() ///
nonotes addnotes("\begin{minipage}{11cm} \scriptsize \vspace{2pt} \emph{Notes:}~The models are defined by the number of observations required to drop an outlier occupation. If the number of observations is less than the number indicated by the name of the model, then the occupation and its associated occupations are dropped. $\mathnormal{p}$-values in parenthesis. Standard errors clustered at the 1910 county level. Effects for age, sex, county, urban status, having children, marital status, birthplace, and year are included.\\ \emph{Source:}~U.S. Census, 1910-1940. \end{minipage}")
