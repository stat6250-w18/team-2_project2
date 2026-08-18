/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for sortedAA, built in
   STAT6250-01_w18-team-2_project2_data_preparation.sas by sorting
   EXP_ANALYTIC_FILE_AA descending by Violent_Incident_Injury. The real
   workbook is pulled from ftp.cde.ca.gov over PROC HTTP; here we ship a
   small hand-built, pre-sorted sample with the same columns so the
   repo's own PROC PRINT step runs unmodified. */
data sortedAA;
    infile datalines dlm='|';
    input Violent_Incident_Injury District_code School_code;
    datalines;
14|62166|6012345
11|61123|6023456
9|60456|6034567
7|62166|6045678
5|59321|6056789
3|58765|6067890
2|60456|6078901
;
run;
