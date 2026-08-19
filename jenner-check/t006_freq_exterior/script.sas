* From STAT6250-01_w17-team-6_project2_data_analysis_by_WH.sas, research
  question: what are the top exterior coverings on houses sold in Ames.
  Methodology: PROC FREQ, ordered by frequency, lists Exterior_1st.
  Note: the source line reads proq freq, a typo for proc freq, corrected
  here since that is the only change needed to run this cell as intended.;

title1 "Question: What are the top 3 type of exterior covering on house in Ames, Iowa that was involved in a sale between AY 2006-2008 and 2009-2010?";

proc freq data=ames_housing_analytic_file order=freq;
    table Exterior_1st / list;
run;

title;
