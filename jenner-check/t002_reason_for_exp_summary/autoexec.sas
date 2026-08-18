/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for reason_for_exp, the dataset built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas from EXP1617_raw
   (Reporting_Category="TA" rows), where each Expulsion_* reason column is
   converted from character to numeric via input(..., ??8.). The real
   workbook is pulled from ftp.cde.ca.gov over PROC HTTP; here we ship a
   small hand-built sample with the same six numeric reason columns so the
   repo's own PROC SQL / PROC TRANSPOSE / PROC GCHART steps run unmodified. */
data reason_for_exp;
    input
        Violent_Incident_injury
        Violent_Inciden_no_injury
        Weapons_Possessi
        Illicit_Drug_Rel
        Defiance_only
        Other_Reasons
    ;
    datalines;
12 4 3 22 8 5
9 6 2 18 11 4
15 3 5 25 7 6
6 2 1 14 5 3
;
run;
