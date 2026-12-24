/* Mock of analysis.data0511: 24 facilities with the variables this excerpt reads */
data data0511;
input questionnaire gi_factype gi_eco gi_servicetype FI_InsurancePay FI_OOPPay FI_Project13Recal FI_TotalSpendRecal SV_RestrainP PL_Policy1 PL_Policy2 SV_Inpatient13 SV_ExamTreatTimes SV_PttTreat13 SV_CareTreatFact13;
datalines;
1 1 1 1 2 120 . 5000 3 1 2 400 . . .
1 2 2 1 3 80 . 7000 4 1 1 350 . . .
1 3 3 3 2 200 12 9000 2 1 1 500 . . .
1 3 4 3 1 150 15 8000 5 2 1 450 . . .
1 3 5 1 4 90 20 6500 3 1 1 300 . . .
1 4 6 3 3 60 . 4000 1 2 2 280 . . .
2 5 1 2 2 30 . . 5 1 1 . . . .
2 6 2 3 3 70 . . 4 1 2 150 . . .
2 7 3 2 2 45 . . 5 2 2 . . . .
3 8 4 2 1 55 . . 3 1 1 . 800 120 .
3 9 5 2 4 25 . . 5 1 2 . 600 90 .
3 10 6 3 2 40 . . 4 2 1 . 900 100 .
3 9 1 2 2 35 . . 5 1 1 . 700 80 .
3 10 2 2 3 50 . . 5 1 1 . 650 70 .
3 11 3 2 2 20 . . 5 2 2 . 500 60 .
3 11 4 2 1 15 . . 5 1 1 . 450 55 .
3 11 5 2 4 18 . . 5 1 1 . 400 40 .
3 11 6 1 2 22 . . 5 1 2 . 380 35 .
7 12 1 3 3 10 . . 5 1 1 . . . 60
7 12 2 3 2 12 . . 5 2 1 . . . 75
7 13 3 3 4 14 . . 4 1 2 . . . 90
7 13 4 3 2 16 . . 5 1 1 . . . 110
1 1 5 3 3 95 . 5500 2 1 1 420 . . .
2 5 6 3 2 65 . . 3 2 1 130 . . .
;
run;

*Create a variable showing level of facility and routine follow-up community care;
data data0511;set data0511;
if gi_factype in (1, 2) then FacilityLevel = 1;
if gi_factype in (3, 4, 5, 6, 7, 8) then FacilityLevel = 2;
if gi_factype in (9, 10) then FacilityLevel = 3;
if gi_factype = 11 then FacilityLevel = 4;
if gi_factype in (12, 13) then FacilityLevel =5;
label FacilityLevel = 'Facility Level';
;run;

proc format;
value questz 1='National Psychiatric Hospital, National Institute of Mental Health, Provincial Psychiatric Hospital, and Mental Health Station'
2 = 'Provincial General Hospital with Mental Health Ward'
3 = 'Provincial Social Disease Protection and Control Center with Mental Health Ward'
4 = 'District Health Center, General Hospital'
5 = 'Commune Health Station'
6 = 'Mental Health Day treatment Hospital'
7 = 'Social Protection Center for People with Mental Disorders or mixed center under social sector';
value faclevelz 1='National level'
2 = 'Provincial level'
3 = 'District level'
4 = 'Commune level'
5 = 'Social services sector';
value	GI_Ecoz	1='Red river delta'
2='Northern midlands and mountain areas'
3='North Central and Central coastal areas'
4= 'Central Highlands'
5='South East'
6='Mekong river delta';
value	GI_Managez	1='Ministry of Health'
2='Department of Health'
3='District Health Centre'
4='Ministry of Labour, Invalids and Social Affairs'
5='Department of Labour, Invalids and Social Affairs'
6='Other';
value	GI_FacTypez	1='National Psychiatric Hospital'
2='National Institute of Mental Health'
3='Provincial Psychiatric Hospital'
4='Provincial Mental Health Station'
5='Mental Health Day treatment Hospital'
6='Provincial General Hospital with Mental Health Ward'
7='Provincial Social Disease Protection and Control Centre with Mental Health Ward'
8='Provincial Preventive Medicine with Mental Health Ward'
9='District Health Centre'
10='District Hospital'
11='Commune Health Station'
12='Social Protection Centre' 
13='Nursing and Rehabilitation Centre for PWMD'
99='Other';
value	GI_ServiceTypez	
1='In-patient' 2='Out-patient' 3='Both' 
4='Diagnosis and referral' 5='No services' 6='Supervision and management' 99='Others';
value	GI_Clientsz	
		1='People with mental disorders only' 2='People with mental disorders and others';
value	GI_IntegrateFacz	1='Independent' 2='Integrated';
value	PL_PsyMedz	1='Yes' 2='No' 3='There is no essential medicines list in the facility' 99='Others';
value	FI_InsurancePayz	1='No mental disorder is covered by social insurance schemes'
2='Only (some) severe mental disorders are covered by social insurance schemes'
3='All severe and some mild mental disorders are covered' 
4='All mental disorders are covered'
5='All mental disorders and all mental health problems of clinical concern are covered'
98='Unknown'	  ;
value 	SV_ExamTreatFreqz	1='Daily' 2='Weekly' 3='Bi-weekly' 99='Others'  ;
value	SV_ExamTreatDeptz	1='Mental health dept/ward' 2='Out-patient dept/ward' 3='General internal dept/ward' 99='Other' ;
value	SV_RestrainPz	1='Over 20% of patients' 2=' 11-20% of patients' 3='6-10% of patients' 4='2-5% of patients' 5='0-1% of patients' 98='Unknown' 	 ;
value	SV_PsyTherapyPz	1='None (0%)' 2='A few (1 - 20%)' 3='Some (21 - 50%)' 4='The majority (51 - 80%)' 5='All or almost all (81 - 100%)' 98='Unknown' 	  ;
value	SV_Antipsychoticz	1='Always' 2='Sometimes' 3='None'  ;
value	SV_Anxiolyticz	1='Always' 2='Sometimes' 3='None'	   ;
value	SV_Antidepressantz	1='Always' 2='Sometimes' 3='None'	   ;
value	SV_MoodStablez	1='Always' 2='Sometimes' 3='None'	   ;
value	SV_Antiepilepticz	1='Always' 2='Sometimes' 3='None'	   ;
value	SV_RuralUsez	1='Substantially over-represented in their use of services'
2='Roughly equally represented in their use of services'
3='Substantially under-represented in their use of services'
98='NA'	  ;
value	SV_MinorUsez	1='Substantially over-represented in their use of services'
2='Roughly equally represented in their use of services'
3='Substantially under-represented in their use of services'
98='NA'	   ;
value	SV_Privatez	1='Great difference' 2='No difference' 98='Unknown'	   ;
value	SV_PrivateWaitz	1='Great difference' 2='No difference' 98='Unknown'	   ;
value	SV_PrivateExamz	1='Great difference' 2='No difference' 98='Unknown'	   ;
value	SV_PrivateBedz	1='Great difference' 2='No difference' 98='Unknown'	   ;
value	PR_Prescribez	1='Not allowed'
2='Primary health care doctors are allowed to prescribe but with restrictions' 
3='Primary health care doctors are allowed to prescribe without restrictions'
4='NA';
value	HR_PsyDeptInChargez	1='Psychiatrist'
2='Non-specialized in psychiatry doctor'
3='Doctor Assisstant'
4='Nurse'
99='Other'	  ;
value	HR_AbroadPz	1='none (0%)'
2='A few (1 - 20%)' 
3='Some (21 - 50%)' 
4='The majority (51 - 80%)'
5='All or almost all (81 - 100%)'
98='Unknown' 	  ;
value	CE_SchoolActivityz	1='No primary and secondary schools (0%)'
2='A few primary and secondary schools (1%-20%)' 
3='Some primary and secondary schools (21%-50%)' 
4='Many primary and secondary schools (51%-80%)' 
5='All or almost all primary and secondary schools (81%-100%)'
98='Unknown';
value	CE_PoliceEducationz	1='No police officers (0%)'
2='Few police officers (1%-20%)' 
3='Some police officers (21%-50%)' 
4='Many police officers (51%-80%)'
5='All or almost all police officers (81%-100%)'
98='Unknown'	  ;
value	CE_JudgeEducationz	1='No judges and lawyers (0%)'
2='Few judges and lawyers (1%-20%)'
3='Some judges and lawyers (21%-50%)'
4='Many judges and lawyers (51%-80%)'
5='All or almost all judges and lawyers (81%-100%)'
98='Unknown'	  ;
value	CE_PrisonPsychosisz	1='Less than 2%'
2='2-5 %'
3='6-10%'
4='11-15%'
5='Greater than 15%'
98='Unknown' 	  ;
value	CE_PrisonRetardz	1='Less than 2%'
2='2-5 %'
3='6-10%'
4='11-15%'
5='Greater than 15%'
98='Unknown' 	  ;
value	CE_PrisonTreatz	1='No prisons (0%)'
 2='A few prisons (1 - 20%)'
 3='Some prisons (21 - 50%)'
4='Majority of prisons (51 - 80%)'
5='All or almost all prisons (81 - 100%)'
98='Unknown'	  ;
value	MR_ReportGov13z	1='No report'
2='Mental health data was published in a report without comments on the data'
3='Mental health data was published in a report with comments on the data'
98='Unknown'	  ;
value others
1='Yes'
2='No'
98='Unknown';
run;

data data0511;set data0511;format
GI_Eco	GI_Ecoz.
GI_FacType	GI_FacTypez.
GI_ServiceType	GI_ServiceTypez.
FacilityLevel faclevelz.
FI_InsurancePay	FI_InsurancePayz.
SV_RestrainP	SV_RestrainPz.
PL_Policy1 PL_Policy2 others.;
run;

proc freq data=data0511;table
(PL_Policy1 PL_Policy2)*facilitylevel
;run;

**Finance variables**;

*Budget for Community Mental Health Project;
proc means data=data0511 n mean min p25 median p75 max;where facilitylevel=2;
var FI_Project13Recal;run;

*Health care spending in mental health hospitals. Note: the template only indicates mental health hospitals, but there are other facilities also asked for this information.;
proc means data=data0511 n mean min p25 median p75 max;where gi_factype = 3;
var FI_TotalSpendRecal;run;

proc freq data=data0511 ;
table FI_InsurancePay*facilitylevel;run;

*Number of patients paying out of pocket;
proc means data=data0511 n mean min p25 median p75 max;
class facilitylevel;var FI_OOPPay;run;
proc means data=data0511 n mean min p25 median p75 max;
var FI_OOPPay;run;

*Percentage of people having to pay OOP among total patients;
data data0511;set data0511;
FI_OOPayPct = .;
if questionnaire = 3 then FI_OOPayPct = FI_OOPPay/(SV_ExamTreatTimes + SV_PttTreat13)*100;
if questionnaire in (1, 2, 6) then FI_OOPayPct = FI_OOPPay/SV_Inpatient13*100;
if questionnaire = 7 then FI_OOPayPct = FI_OOPPay/SV_CareTreatFact13*100;run;
proc means data=data0511 n mean min p25 median p75 max;
class facilitylevel;var FI_OOPayPct;run;
proc means data=data0511 n mean min p25 median p75 max;
var FI_OOPayPct;run;

proc freq data=data0511;
table 
facilitylevel*SV_RestrainP
;run;

*Mobile mental health clinic team;
