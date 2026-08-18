/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for total_exp, built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas from EXP1617_raw
   (Reporting_Category="TA" rows, rows with missing School_Name deleted),
   then sorted nodupkey descending by Expulsions. The real workbook is
   pulled from ftp.cde.ca.gov over PROC HTTP; here we ship a small
   hand-built, pre-sorted sample with the same four columns so the repo's
   own PROC PRINT (with an ID statement) runs unmodified. */
data total_exp;
    infile datalines dlm='|';
    length School_Name $40 County_Name $20;
    input School_Name $ School_Code County_Name $ Expulsions;
    datalines;
Las Plumas High|6012345|Butte|41
Pershing Continuation High|6023456|Butte|33
Lemoore High|6034567|Kings|29
Oroville High|6045678|Butte|27
Liberty Middle|6056789|Kings|22
Central Valley High|6067890|Fresno|15
Riverbend Middle|6078901|Fresno|9
;
run;
