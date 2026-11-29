*** Tables and Figures: Regression Analysis

/*--------------

1. OLS For different outcome vars
2. Heterogeneity by covars

--------------*/

*****************************************************************************************************

* Preamble
do "preamble.do" // defines covariates for heterogeneity & variable lists for regression loops 

*****************************************************************************************************

* 1. OLS For different outcome vars

local xlist_ind
foreach v of global xlist {
    local xlist_ind `xlist_ind' i.`v'
}

foreach y in $ylist {
    quietly eststo `y'_ols_reg: areg `y' 1.$ARE#i.year `xlist_ind' i.year if year>1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
    estimates store ols_reg_`y'
}

*****************************************************************************************************

* 2. Heterogeneity by covars

* General heterogeneity analysis for all outcomes and by all covariates
foreach y in $ylist {
    foreach x in $xlist {
        quietly levelsof `x', local(levels_`x')
        foreach r of local levels_`x' { 
            quietly eststo `y'_`x'_`r': areg `y' 1.$ARE#(i.year) `xlist_ind' i.year if `x' == `r' & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
        }
    }    
}

* Effects on white men
foreach y in $ylist {
    quietly eststo white_men_`y': areg `y' 1.$ARE#(i.year) `xlist_ind' i.year if sex == 0 & racei == 0 & year > 1910 & $areocccount >= $arenumber, absorb(county_1910) vce(cluster county_1910)
}

estimates dir
estwrite * using "../Data_Census/main_results", replace