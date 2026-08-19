* From STAT6250-01_w17-team-6_project2_data_analysis_by_BG.sas, research
  question: how does selling price vary with the number of rooms in a house.
  Methodology: PROC FREQ tabulates the room counts, then PROC SGPLOT fits a
  scatter + regression line of SalePrice against TotRms_AbvGrd.;

title1 "Research Question: What are the preferred number of rooms for homebuyers and how does the selling price vary with the number of rooms in a house?";

proc freq data=ames_housing_analytic_file order=freq;
   table TotRms_AbvGrd / nocum nopercent;
run;

proc sgplot data=ames_housing_analytic_file noautolegend;
   reg y=SalePrice x=TotRms_AbvGrd;
run;

title;
