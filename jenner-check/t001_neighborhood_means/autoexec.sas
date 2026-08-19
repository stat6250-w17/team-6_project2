options obs=100; /* cap input rows for the captured run */

/* Mock analytic dataset shaped like ames_housing_analytic_file, the dataset
   built by STAT6250-01_w17-team-6_project2_data_preparation.sas from the
   repo's data/AmesHousing_Data{1,2,3}.xls (the public Ames, IA housing
   dataset, De Cock 2011, Journal of Statistical Education). Synthetic rows,
   same column set/types the analysis scripts read. */
data ames_housing_analytic_file;
  length Neighborhood $8 Exterior_1st $8 Central_Air $1;
  input Neighborhood $ Exterior_1st $ Year_Built Lot_Area Overall_Cond
        Total_Bsmt_SF Full_Bath Bedroom_AbvGr TotRms_AbvGrd Fireplaces
        Wood_Deck_SF Open_Porch_SF Pool_Area Garage_Area Garage_Cars
        Central_Air $ SalePrice;
  Log_SalePrice = log(SalePrice + 1);
  datalines;
CollgCr VinylSd 1955 11024 4 285 1 2 7 1 0 0 0 0 0 Y 115945
BrkSide Plywood 1923 9515 8 1330 3 4 9 1 200 40 0 0 0 Y 171671
Gilbert HdBoard 1955 8094 4 1960 2 2 6 1 0 40 0 300 1 N 189199
NAmes WdSdng 1988 7090 6 161 3 3 10 2 100 80 0 240 1 Y 124411
Edwards HdBoard 1930 10628 9 206 2 3 8 1 0 40 0 300 1 Y 144184
Somerst VinylSd 1997 8607 7 1493 1 3 7 1 100 80 0 240 1 Y 197709
NAmes MetalSd 1924 13336 6 548 1 3 8 1 0 60 0 400 2 Y 153809
Somerst MetalSd 1951 11609 8 1197 2 4 9 0 0 80 0 400 2 Y 202722
NAmes VinylSd 1939 8242 9 1393 2 2 7 1 200 60 0 480 2 Y 188824
NAmes VinylSd 2007 11743 9 1312 2 2 7 1 0 60 0 0 0 Y 175762
OldTown Plywood 1933 12779 9 1308 3 3 8 1 0 80 0 480 2 Y 203633
NridgHt WdSdng 1922 6665 5 1799 2 3 7 0 200 0 0 0 0 Y 177594
CollgCr Plywood 1936 7207 8 973 3 3 9 2 200 60 0 240 1 N 168689
Edwards HdBoard 1971 15236 6 1842 3 4 9 0 0 0 0 300 1 Y 230915
BrkSide MetalSd 1995 10216 3 145 1 3 6 0 100 0 0 480 2 Y 140223
Sawyer MetalSd 1989 7335 8 1915 3 4 9 1 150 20 0 0 0 Y 197148
Gilbert HdBoard 1974 16470 6 1769 1 2 5 1 100 0 0 240 1 Y 199502
BrkSide WdSdng 1937 16824 4 570 2 3 7 1 200 0 0 0 0 N 161816
NAmes VinylSd 1950 8449 6 994 2 3 8 0 0 60 0 0 0 Y 140897
Sawyer HdBoard 1974 18947 4 388 2 3 7 2 200 0 0 528 2 Y 172614
NAmes Plywood 1981 19477 9 1087 1 2 7 0 0 0 0 480 2 Y 220586
Edwards WdSdng 1935 11067 7 1217 1 2 6 2 200 80 0 300 1 Y 163424
NridgHt MetalSd 1953 15969 4 1375 2 4 9 0 0 60 0 480 2 N 206533
CollgCr Plywood 1947 19576 5 271 2 2 6 1 100 20 0 400 2 N 175271
Somerst Plywood 2003 3256 8 1673 3 3 10 0 0 40 0 0 0 Y 184065
BrkSide MetalSd 1954 12232 7 431 2 3 9 1 200 60 0 300 1 Y 146660
Gilbert HdBoard 1925 3116 5 1579 1 3 6 1 200 60 0 480 2 Y 160323
CollgCr MetalSd 1989 4180 9 756 3 3 9 0 0 40 0 300 1 Y 167185
NridgHt MetalSd 2007 11176 8 210 2 4 10 0 0 20 0 240 1 Y 140790
OldTown HdBoard 1972 11131 5 326 1 4 7 1 0 20 0 400 2 Y 146833
;
run;

/* Custom format from STAT6250-01_w17-team-6_project2_data_preparation.sas,
   mapping the dataset's short neighborhood codes to full names. */
proc format;
   value $neighborfmt 'Blmngtn' = "Bloomington Heights"
                      'Blueste' = "Bluestem"
                      'BrDale'  = "Briardale"
                      'BrkSide' = "Brookside"
                      'ClearCr' = "Clear Creek"
                      'CollgCr' = "College Creek"
                      'Crawfor' = "Crawford"
                      'GrnHill' = "Green Hills"
                      'IDOTRR'  = "Iowa DOT and Rail Road"
                      'Landmrk' = "Landmark"
                      'MeadowV' = "Meadow Village"
                      'Mitchel' = "Mitchell"
                      'NAmes'   = "North Ames"
                      'NoRidge' = "Northridge"
                      'NPkVill' = "Northpark Villa"
                      'NridgHt' = "Northridge Heights"
                      'NWAmes'  = "Northwest Ames"
                      'OldTown' = "Old Town"
                      'SWISU'   = "South & West of Iowa State University"
                      'SawyerW' = "Sawyer West"
                      'Somerst' = "Somerset"
                      'StoneBr' = "Stone Brook"
                      'Timber'  = "Timberland";
run;
