*
Research Question: What is the most likely cause of expulsion?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_LC.sas, unmodified
except that reason_for_exp is supplied by this bundle's autoexec.sas
instead of %include-ing the full data_preparation.sas pipeline)
;

title1
'Research Question: What is the most likely cause of expulsion?'
;

title2
'Rationale: This would help identify which behaviors are most problematic'
;

title3
'"and could help school administration and counselors target more at risk students.'
;

footnote1
"Based on the output above, illicit drug use was the most common cause of expulsion."
;

proc sql;
	create table Total_reasons_for_exp as
	select sum(Defiance_only) as Defiance_Expulsions,
	sum(Violent_Incident_injury) as Violent_incident_injury,
	sum(Violent_Inciden_no_injury) as Violent_Incident_no_injury,
	sum(Weapons_Possessi) as Weapons_Possession,
	sum(Illicit_Drug_Rel) as Illicit_Drug_Related,
	sum(Other_Reasons) as Other
	from reason_for_exp;
quit;
proc transpose
	data=Total_reasons_for_exp
	out=Total_reasons_for_exp
 (KEEP=_NAME_ COL1
 RENAME=(COL1=Total));
run;
proc print data=Total_reasons_for_exp;
run;
title;
footnote;
