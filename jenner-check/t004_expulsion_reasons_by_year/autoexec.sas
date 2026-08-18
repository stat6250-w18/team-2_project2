/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for exp_analytic_file_ak, built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas by stacking
   renamed EXP1617_raw_sorted_ak and EXP1516_raw_sorted_ak. The real
   workbooks are pulled from ftp.cde.ca.gov over PROC HTTP; here we ship a
   small hand-built sample with the same character-valued Expulsion_*
   reason columns (as in the raw CDE export, summed via input(...,8.) in
   the repo's own PROC SQL step) plus Aggregate_level, so that step runs
   unmodified. */
data exp_analytic_file_ak;
    length Aggregate_level $1
           Expulsion_Violent_Injury Expulsion_Violent_No_Injury
           Expulsion_Weapons Expulsion_Drug_Related
           Expulsion_Defiance Expulsion_Other_Reasons $8;
    infile datalines dlm='|';
    input Aggregate_level $ Expulsion_Violent_Injury $
          Expulsion_Violent_No_Injury $ Expulsion_Weapons $
          Expulsion_Drug_Related $ Expulsion_Defiance $
          Expulsion_Other_Reasons $;
    datalines;
T|18|6|5|30|10|7
T|14|5|4|24|9|6
S|3|1|1|5|2|1
S|2|0|1|4|1|1
;
run;
