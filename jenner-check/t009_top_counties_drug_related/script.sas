*
Research Question: What are the top ten counties had the highest drug
related expulsions?

(from STAT6250-01_w18-team-2_project2_data_analysis_by_AA.sas, unmodified
except that Drug_Sorted_AA is supplied by this bundle's autoexec.sas
instead of %include-ing the full data_preparation.sas pipeline)
;

title1
'Research Question: What are the top ten counties had the highest drug related expulsions?'
;

title2
"Rationale: By using dataset EXP1516 and EXP1617 we can identify which counties are having the highest drug related problems and if law enforcement should get involved."
;

footnote1
"The County with the highest expulsion due to drugs is missing County Name therefore cannot be identified."
;

footnote2
"The most problematic counties are located in Southern California."
;

footnote3
"This suggests drugs are being traded near this region and further investigation with law enforcement should be made to elimate drug abuse."
;

proc print
        data=Drug_Sorted_AA (obs=10)
    ;
    id
        County_name
    ;
    var
        illicit_Drug_Rel District_code
    ;
    title
        'Top counties in CA with the highest number of drug related expulsions between 2015-2017';
run;

title;
footnote;
