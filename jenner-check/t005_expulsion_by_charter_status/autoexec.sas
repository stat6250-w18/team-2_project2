/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for exp_analytic_file_ak, built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas by stacking
   renamed EXP1617_raw_sorted_ak and EXP1516_raw_sorted_ak. The real
   workbooks are pulled from ftp.cde.ca.gov over PROC HTTP; here we ship a
   small hand-built sample with Charter_School and a character-valued
   Expulsion_Rate column (summed via input(...,8.) in the repo's own PROC
   SQL group-by), plus Aggregate_level, so that step runs unmodified. */
data exp_analytic_file_ak;
    length Aggregate_level $1 Charter_School $1 Expulsion_Rate $8;
    infile datalines dlm='|';
    input Aggregate_level $ Charter_School $ Expulsion_Rate $;
    datalines;
S|Y|0.4
S|Y|0.6
S|Y|0.3
S|N|1.2
S|N|0.9
S|N|1.5
S|N|1.1
T|Y|0.5
T|N|1.3
;
run;
