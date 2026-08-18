*
Research Question: What are the factors contributing to expulsion?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_AK.sas, unmodified
except that exp_analytic_file_ak is supplied by this bundle's
autoexec.sas instead of %include-ing the full data_preparation.sas
pipeline, and the PROC GCHART bar chart is replaced with a PROC PRINT of
the same transposed totals so the result is a text listing)
;

title1
'Research Question : What are the factors contributing to expulsion?'
;

title2
'Rationale:This would help in focusing more on those factors and help in overcoming expulsion.'
;

footnote1
"Analysis shows that Expulsion rate is higher for Drug related incidents."
;

footnote2
"It is followed by Violent behaviours."
;

proc sql;
	create table Expulsion_Reasons as
	select sum(input(Expulsion_Violent_Injury, 8.)) as Expulsion_Violent_Injury,
    	sum(input(Expulsion_Violent_No_Injury, 8.)) as Expulsion_Violent_No_Injury,
    	sum(input(Expulsion_Weapons, 8.)) as Expulsion_Weapons,
    	sum(input(Expulsion_Drug_Related, 8.)) as Expulsion_Drug_Related,
    	sum(input(Expulsion_Defiance, 8.)) as Expulsion_Defiance,
    	sum(input(Expulsion_Other_Reasons, 8.)) as Expulsion_Other_Reasons
	from Exp_analytic_file_ak
    	where Aggregate_Level="T";
quit;
proc transpose
	data=Expulsion_Reasons
	out=Expulsion_Reasons
 (KEEP=_NAME_ COL1
 RENAME=(COL1=Total));
run;
proc print data=Expulsion_Reasons;
    title3 'Reasons for Expulsion 2015-17';
    label _NAME_='Expulsion Reason' Total='Number of Expulsions';
run;
title;
footnote;
