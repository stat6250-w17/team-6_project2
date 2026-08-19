* From STAT6250-01_w17-team-6_project2_data_analysis_by_BG.sas -- the same
  neighborhoods-vs-price question, plotted this time: boxplots of sale price
  vs neighborhood, one box per neighborhood, showing medians, IQRs and
  outliers.;

title1 "Boxplots of Sale Price vs Neighborhoods";

ods graphics on / height=8in;
proc sgplot data=ames_housing_analytic_file;
    hbox SalePrice / category=Neighborhood;
run;
ods graphics off;

title;
