*** Tables and Figures: Regression Results

ssc install coefplot, replace
*global ARE c


capture cd "/Users/arniekarapetyan/Hunter College Dropbox/Arnie Karapetyan/Hunter/Semester_8/AK_Thesis/Analysis_Census"
capture cd "C:\Users\Arnie\Hunter College Dropbox\Arnie Karapetyan\Hunter\Semester_8\AK_Thesis\Analysis_Census"

*****************************************************************************************************

*use "../Data-Census/temp_data1.dta", clear
*estimates use "../Data-Census/temp_data1.ster"

estread using "../Data-Census/temp_data2"

* Main Results
coefplot (ols_reg_migr, label("Migration")), ///
keep(1.LIB*) xline(0, lwidth(thick)) rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Change in Migration", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(off) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(ols_migration, replace)
graph export "results/migration_main.pdf", name(ols_migration) replace

coefplot (ols_reg_occscore, label("Occscore") lwidth(vvthick)), ///
keep(1.LIB*) rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Change in Occupation Score", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(off) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(ols_occscore, replace)
graph export "results/occscore_main.pdf", name(ols_occscore) replace

coefplot (ols_reg_sei, label("SEI") lwidth(vvthick)), ///
keep(1.LIB*) rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Duncan Index", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(off) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(ols_sei, replace)

coefplot (ols_reg_presgl, label("Presgl") lwidth(vvthick)), ///
keep(1.LIB*) rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Prestige Score", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(off) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(ols_presgl, replace)

coefplot (ols_reg_npboss50, label("NPBOSS50") lwidth(vvthick)), ///
keep(1.LIB*) rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Nam-Boyd Score", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(off) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(ols_npboss50, replace)

graph combine ols_occscore ols_migration, cols(2) imargin(small) altshrink xsize(10) ysize(5) name(occupation_plots, replace) title("Main Outcomes", size(vlarge))
graph export "results/occ_main_sex_urb.pdf", name(occupation_plots) replace

******************************

*** Heterogeneity
** Migration Plots
* Sex
coefplot (men_migr, label("Men")) (women_migr, label("Women")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Sex", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(sex_migr, replace)

*Urban Status
coefplot (rural_migr, label("Rural")) (urban_migr, label("Urban")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Urban Status", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(urban_migr, replace)

* Child Status
coefplot (no_child_migr, label("No Children")) (w_child_migr, label("With Children")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Child Status", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(child_migr, replace)

* Farm Status
coefplot (no_farm_migr, label("Not Farm")) (farm_migr, label("Farm")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Farm Status", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(farm_migr, replace)

graph combine sex_migr urban_migr child_migr farm_migr, cols(2) imargin(small) altshrink xsize(10) ysize(10) name(migration_plots, replace) title("Migration Heterogeneity", size(vlarge))
graph export "results/effect_on_migration.pdf", name(migration_plots) replace

graph combine sex_migr urban_migr, cols(2) imargin(small) altshrink xsize(10) ysize(5) name(migration_plots, replace) title("Migration Heterogeneity", size(vlarge))
graph export "results/migr_het_sex_urb.pdf", name(migration_plots) replace

************************

** Occscore Plots
* Sex
coefplot (men_occscore, label("Men")) (women_occscore, label("Women")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Sex", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(sex_occscore, replace)

* Urban Status
coefplot (rural_occscore, label("Rural")) (urban_occscore, label("Urban")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Urban Status", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(urban_occscore, replace)

* Child Status
coefplot (no_child_occscore, label("No Children")) (w_child_occscore, label("With Children")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Child Status", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(child_occscore, replace)

* Farm Status
coefplot (no_farm_occscore, label("No Children")) (farm_occscore, label("With Children")), keep(1.LIB*) xline(0, lwidth(thick)) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Farm Status", size(vlarge)) ciopts(lwidth(thick)) xscale(lwidth(thick)) yscale(lwidth(thick)) legend(position(6) cols(2)) aspectratio(1) xlabel(, labsize(vlarge)) ylabel(, labsize(vlarge)) name(farm_occscore, replace)

graph combine sex_occscore urban_occscore child_occscore farm_occscore, cols(2) imargin(small) altshrink xsize(10) ysize(10) name(occupation_plots, replace) title("Occupation Score Plots", size(vlarge))
graph export "results/effect_on_occupation.pdf", name(occupation_plots) replace

graph combine sex_occscore urban_occscore, cols(2) imargin(small) altshrink xsize(10) ysize(5) name(occupation_plots, replace) title("Occupation Score Heterogeneity", size(vlarge))
graph export "results/occ_het_sex_urb.pdf", name(occupation_plots) replace


/*
coefplot (race1_migr, label("White")) (race2_migr, label("Black")), keep(1.LIB*) xline(0) ///
rename( 1.LIB_ARE#1920.year = "Effect in 1920" 1.LIB_ARE#1930.year = "Effect in 1930" 1.LIB_ARE#1940.year = "Effect in 1940") ///
title("Race") name(race_migr, replace)