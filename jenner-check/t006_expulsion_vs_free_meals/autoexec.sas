/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for Exp_frpm_analytic_file, built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas by merging
   FRM1617_raw_sorted and EXP1617_raw_sorted on the county/district/school
   composite key. The real workbooks are pulled from ftp.cde.ca.gov /
   www.cde.ca.gov over PROC HTTP; here we ship a small hand-built sample
   with the same columns (School_Code, Unduplicated_Total_Expulsion,
   Free_Meal_Count) so the repo's own PROC SQL group-by step runs
   unmodified. */
data Exp_frpm_analytic_file;
    infile datalines dlm='|';
    input School_Code Unduplicated_Total_Expulsion Free_Meal_Count;
    datalines;
6012345|3|210
6023456|3|180
6034567|1|95
6045678|1|120
6056789|0|60
6067890|2|150
6078901|2|140
;
run;
