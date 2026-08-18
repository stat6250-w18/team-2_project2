/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for Drug_Sorted_AA, built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas by sorting
   EXP_ANALYTIC_FILE_AA descending by Illicit_Drug_Rel. The real workbook
   is pulled from ftp.cde.ca.gov over PROC HTTP; here we ship a small
   hand-built, pre-sorted sample with the same columns so the repo's own
   PROC PRINT step (with an ID statement) runs unmodified. */
data Drug_Sorted_AA;
    infile datalines dlm='|';
    length County_name $20;
    input Illicit_Drug_Rel District_code County_name $;
    datalines;
19|59321|Los Angeles
16|58765|San Diego
14|62166|Butte
11|60456|Fresno
9|61123|Kern
7|59321|Los Angeles
5|58765|San Diego
;
run;
