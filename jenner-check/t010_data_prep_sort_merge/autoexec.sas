/* cap input rows for the captured run */
options obs=100;

/* Mock stand-ins for EXP1617_raw and FRM1617_raw as they land straight
   out of PROC IMPORT in STAT6250-01_w18-team-2_project2_data_preparation.sas
   (auto-generated VAR9/VAR19/VAR22 column names, one duplicate composite
   key on purpose to exercise NODUPKEY/DUPOUT). The real workbooks are
   pulled from ftp.cde.ca.gov / www.cde.ca.gov over PROC HTTP; here we
   ship a small hand-built sample with the same raw column names so the
   repo's own PROC SORT + DATA MERGE steps run unmodified. */
data EXP1617_raw;
    infile datalines dlm='|' missover;
    length VAR9 $1;
    input County_Code District_Code School_Code VAR9 $ VAR22;
    datalines;
1|59321|6012345|Y|0
1|59321|6012345|Y|0
1|59321|6023456|N|1
2|60456|6034567|N|0
2|60456|6045678|Y|0
3|62166|6056789|N|1
;
run;

data FRM1617_raw;
    infile datalines dlm='|' missover;
    input County_Code District_Code School_Code VAR19;
    datalines;
1|59321|6012345|210
1|59321|6023456|180
2|60456|6034567|95
2|60456|6045678|120
3|62166|6056789|60
;
run;
