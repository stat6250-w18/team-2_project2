*
Research Question: How does charter schools compare to public schools in
expulsion?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_AK.sas, unmodified
except that exp_analytic_file_ak is supplied by this bundle's
autoexec.sas instead of %include-ing the full data_preparation.sas
pipeline)
;

title1
'Research Question: How does charter schools compare to public schools in expulsion?'
;

title2
'Rationale:This will help in identifying which schools perform better and look at adopting any best practices.'
;

footnote1
"Initial analysis shows expulsions are significantly lesser in Charter Schools compared to Non charter schools."
;

footnote2
"Analysis can further be drilled down to factor levels and identify best practices adopted in Charter Schools."
;

proc sql;
	create table Expulsion_Charter as
	select Charter_School,
	sum(input(Expulsion_Rate, 8.)) as Expulsion_Rate
    	from Exp_analytic_file_ak
    	where Aggregate_Level="S"
	group by Charter_School;
quit;
proc sql;
	select *
	from Expulsion_Charter;
quit;
run;
title;
footnote;
