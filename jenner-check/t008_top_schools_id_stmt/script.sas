*
Research Question: What are the top five schools that have experienced
the most expulsion from 2015 to 2017?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_AA.sas, unmodified
except that total_exp is supplied by this bundle's autoexec.sas instead
of %include-ing the full data_preparation.sas pipeline)
;

title1
'Research Question: What are the top five schools that have experienced the most expulsion from 2015 to 2017?'
;

title2
'Rationale: This would help us continue on from our previous research question and identify exactly which schools have the highest expulsion using datasets Exp1516 and Exp1617.'
;

footnote1
"The top five schools are Las Plumas High, Pershing Continuation High, Lemoore High, Oroville High, Liberty Middle."
;

footnote2
"County name is also listed to identify if schools with highest expulsion rates are from the same county"
;

footnote3
"This suggests Butte and Kings County need more outreach programs to decrease expulsion rate."
;

footnote4
"The number of expulsion rates may be much higher in other schools hence this does not account for missing or unreported data"
;

proc print
        data=total_exp(obs=10)
    ;
    id
        school_name
    ;
    var
        expulsions county_name
    ;
    title
       'Top schools with the highest number of expulsions between 2015-2017';
run;

title;
footnote;
