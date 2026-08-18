*
Research Question: What are the top three districts that have experienced
the most expulsions due to violent incidents with injury from 2015 to
2017?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_AA.sas, unmodified
except that sortedAA is supplied by this bundle's autoexec.sas instead of
%include-ing the full data_preparation.sas pipeline)
;

title1
'Research Question: What are the top three districts that have experienced the most expulsions due to violent incidents with injury from 2015 to 2017?'
;

title2
'Rationale: This could help us identify which districts have the most expulsions with violence and consequently consider the appropriate outreach program using datasets EXP1516 and EXP1617.'
;

footnote1
"The top three districts are missing district and school codes and consequently cannot be identified."
;

footnote2
"The district that can be identified with the highest expulsion rate is district 62166"
;

footnote3
"Further analysis and data cleaning needs to be completed to properly answer the research question."
;

Proc Print
	data=sortedAA (obs=10)
     ;
     var
	Violent_Incident_Injury district_code School_code
     ;
     title
	'Districts with highest injury related expulsions between 2015-2017 in CA'
     ;
     title2
	'Listed by district and school code'
     ;
run;

title;
footnote;
