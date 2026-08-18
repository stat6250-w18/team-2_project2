*
From STAT6250-01_w18-team-2_project2_data_preparation.sas: sort and check
raw datasets for duplicates with respect to their unique ids, then merge
the 2016-17 EXP and FRPM datasets horizontally on the county/district/
school composite key. Unmodified from the repo except that this bundle's
autoexec.sas supplies EXP1617_raw / FRM1617_raw directly (in place of the
PROC HTTP fetch + PROC IMPORT of the CDE workbook), and the unrelated
EXP1516_raw / exp_analytic_file (vertical-stack) steps are omitted since
this bundle isolates the horizontal-merge path.
;

proc sort
        nodupkey
        data=EXP1617_raw
        dupout=EXP1617_raw_dups
        out=EXP1617_raw_sorted (RENAME = (VAR22=Errate_Flag))
    ;
    by
        County_Code
        District_Code
        School_Code
    ;
run;
proc sort
        nodupkey
        data=FRM1617_raw
        dupout=FRM1617_raw_dups
        out=FRM1617_raw_sorted
    ;
    by
        County_Code
        District_Code
        School_Code
    ;
run;

data exp_frpm_analytic_file;
    retain
        County_Code
        District_Code
        School_Code
        Charter_School
        Free_Meal_Count
    ;
    keep
        County_Code
        District_Code
        School_Code
        Charter
        Free_Meal_Count
    ;
    merge
        FRM1617_raw_sorted(RENAME = (VAR19=Free_Meal_Count))
        EXP1617_raw_sorted(RENAME=(Var9=Charter))
    ;
    by
        County_Code
        District_Code
        School_Code
    ;
run;

proc print data=EXP1617_raw_dups;
    title 'Duplicate rows removed by NODUPKEY';
run;

proc print data=exp_frpm_analytic_file;
    title 'Merged exp_frpm_analytic_file';
run;
