* From STAT6250-01_w17-team-6_project2_data_analysis_by_MM.sas, research
  question: does the presence of central air relate to sale price.
  Methodology: PROC FREQ crosstabs SalePrice (bucketed by the spfmt format)
  against Central_Air (relabeled by the cafmt format).;

title1 "Research Question 2: Does the presence of a central air conditioner in the home have an relationship with the sale price?";

proc freq data=ames_housing_analytic_file;
          tables SalePrice*Central_Air / nocum norow nocol;
          format SalePrice spfmt.
                 Central_Air $cafmt.;
run;

title;
