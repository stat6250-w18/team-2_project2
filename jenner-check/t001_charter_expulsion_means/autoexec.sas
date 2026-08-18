/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for exp_temp, the dataset built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas from EXP1617_raw
   (Reporting_Category="TA" rows, Expulsion_Rate converted with
   input(Expulsion_Rate, ??8.)). The real workbook is pulled from
   ftp.cde.ca.gov over PROC HTTP; here we ship a small hand-built sample
   with the same two columns (Charter, exprate) and value shape so the
   repo's own PROC MEANS step runs unmodified. */
data exp_temp;
    length Charter $1;
    input Charter $ exprate;
    datalines;
Y 0.4
Y 0.6
Y 0.3
Y 0.5
N 1.2
N 0.9
N 1.5
N 1.1
N 0.8
N 1.3
;
run;
