macro drop _all

* Global variables for regression loops

global ARE LIB_ARE // choice definition for ARE variable
global areocccount = lib_areocccount // choice definition for occupation count variable
global arenumber = 5 // used for dropping outlier occupations with less than 5 people

global ylist occscore sei presgl erscor50 edscor50 npboss50 migr // Outcomes of interest
global xlist i.age i.urbanind i.sex i.racei i.us_born i.has_child2 // Covariates for regression
global zlist cat_age urbanind sex racei us_born has_child2 // Covariates for heterogeneity analysis

macro list ylist xlist zlist arenumber areocccount ARE