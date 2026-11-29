*** Tables and Figures: Robustness For the Appendix

/*--------------

1. ARE robustness Liberal
2. ARE robustness Conservative

--------------*/

************************************************************************************


* Preamble
do "preamble.do"

local xlist_ind
foreach v of global xlist {
    local xlist_ind `xlist_ind' i.`v'
}

foreach num of numlist 5 20 30 40 50 60 70 80 90 100 {
    quietly eststo lib`num': areg occscore 1.LIB_ARE#(i.year) `xlist_ind' i.year if year >1910 & lib_areocccount >= `num', absorb(county_1910) vce(cluster county_1910)
}

foreach num of numlist 5 20 30 40 50 60 70 80 90 100 {
    quietly eststo con`num': areg occscore 1.CON_ARE#(i.year) `xlist_ind' i.year if year >1910 & con_areocccount >= `num', absorb(county_1910) vce(cluster county_1910)
}


************************************************************************************

estimates dir
estwrite * using "../Data_Census/ARE_robustness_results", replace