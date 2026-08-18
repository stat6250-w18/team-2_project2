*
Research Question: Which schools have the highest expulsion rates?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_LC.sas, unmodified
except that total_exp is supplied by this bundle's autoexec.sas instead of
%include-ing the full data_preparation.sas pipeline)
;

title1
'Research Question: Which schools have the highest expulsion rates?'
;

title2
'Rationale: This would allow policy makers to target specific schools in trying to alleviate expulsion rates.'
;

footnote1
"Las Plumas High School has the highest number of expulsions in the state of California"
;

footnote2
"Las Plumas High School is located in Oroville and has a student body of about 1,100"
;

proc print
	data = total_exp(obs=5);
run;
title;
footnote;
