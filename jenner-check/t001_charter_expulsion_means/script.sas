*
Research Question: Do charter schools have higher expulsion rates than
regular public schools?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_LC.sas, unmodified
except that exp_temp is supplied by this bundle's autoexec.sas instead of
%include-ing the full data_preparation.sas pipeline)
;

title1
'Research Question: Do charter schools have higher expulsion rates than regular public schools?'
;

title2
'Rationale: This would help identify which type of school has higher expulsion rates and could help policy makers better allocate funds.'
;

footnote1
"Based on this data charter schools have a lower expulsion rate than those that are not charter schools."
;

footnote2
"This may be because charter schools have policies that differ from public schools regarding expulsions"
;

proc means
	data = exp_temp mean
	;
	class Charter;
	var exprate;
run;
title;
footnote;
