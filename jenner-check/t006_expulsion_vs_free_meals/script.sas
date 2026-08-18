*
Research Question: Does Reduced Meals program help in controlling the
expulsion?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_AK.sas, unmodified
except that Exp_frpm_analytic_file is supplied by this bundle's
autoexec.sas instead of %include-ing the full data_preparation.sas
pipeline)
;

title1
'Research Question: Does Reduced Meals program help in controlling the expulsion?'
;

title2
'Rationale: This can help in identifying if student benefits, encourage students to grow up with good behaivours controlling the expulsion scenarios.'
;

footnote1
"Analysis clearly proves that Expulsion cases seems to be decrease with signigicant offering of the Free Meal programs"
;

footnote2
"Given this relationship, further analysis should be done with more data and if proved, schools should look at adopting Reduced Meals program."
;

proc sql;
	create table Expulsion_Free_Meals as
	select Unduplicated_Total_Expulsion,
	sum(Free_Meal_count) as Free_Meal_Count
	from Exp_frpm_analytic_file
	where School_Code > 0
    group by Unduplicated_Total_Expulsion;
quit;
proc sql;
	select *
	from Expulsion_Free_Meals;
quit;
run;
title;
footnote;
