* From STAT6250-01_w17-team-6_project2_data_analysis_by_BG.sas, research
  question: what are the significant variables that highly impact selling
  price. Methodology: PROC REG with stepwise selection fits a linear model
  for Log_SalePrice against the feature set at sle=sls=0.1.;

title1 "Research Question: What are the significant variables that highly impact the selling price of a house?";

proc reg data=ames_housing_analytic_file;
   model Log_SalePrice = Lot_Area
                         Overall_Cond
                         Total_Bsmt_SF
                         Full_Bath
                         Bedroom_AbvGr
                         TotRms_AbvGrd
                         Year_Built
                         Fireplaces
                         Wood_Deck_SF
                         Open_Porch_SF
                         Pool_Area
                         Garage_Area / selection=stepwise sle=0.1 sls=0.1;
    label Lot_Area = 'Lot size in square feet'
          Overall_Cond = 'Rates the overall material and finish of the house'
          Total_Bsmt_SF = 'Total square feet of basement area'
          Full_Bath = 'Full bathrooms above grade'
          Bedroom_AbvGr = 'Bedrooms above grade'
          TotRms_AbvGrd = 'Total rooms above grade'
          Year_Built = 'Original construction year'
          Fireplaces = 'Number of fireplaces'
          Wood_Deck_SF = 'Wood deck area in square feet'
          Open_Porch_SF = 'Open porch area in square feet'
          Pool_Area = 'Pool area in square feet'
          Garage_Area = 'Size of garage in square feet';
run;
quit;

title;
