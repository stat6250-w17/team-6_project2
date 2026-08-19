* From STAT6250-01_w17-team-6_project2_data_analysis_by_BG.sas, research
  question: how does the sales price of houses vary with respect to
  neighborhoods. Methodology: PROC MEANS calculates the average selling
  price in each neighborhood, then PROC SORT and PROC PRINT display the
  means in descending order.;

title1 "Research Question: How does the sales price of houses vary with respect to neighborhoods?";
title2 "Rationale: This analysis will help identify expensive and cheaper neighborhoods.";
title3 "The table shows the average sale price for each neighborhood with decreasing sale price.";

proc means
        mean
        noprint
        data=ames_housing_analytic_file
    ;
    class Neighborhood;
    var SalePrice;
    output out=ames_housing_temp;
run;

proc sort data=ames_housing_temp(where=(_STAT_="MEAN"));
    by descending SalePrice;
run;

proc print data=ames_housing_temp;
    var Neighborhood SalePrice;
    format Neighborhood $neighborfmt.;
run;

title;
