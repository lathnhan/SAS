/* Mock of w1 (Add Health wave I): 20 students in school 058, up to 5 male and 5 female friend nominations; 2001/2002 are nominees outside the sample */
data w1;
input id scid w1mf_aid1-w1mf_aid5 w1ff_aid1-w1ff_aid5;
label w1mf_aid1='W1 male friend 1' w1mf_aid2='W1 male friend 2' w1mf_aid3='W1 male friend 3' w1mf_aid4='W1 male friend 4' w1mf_aid5='W1 male friend 5' w1ff_aid1='W1 female friend 1' w1ff_aid2='W1 female friend 2' w1ff_aid3='W1 female friend 3' w1ff_aid4='W1 female friend 4' w1ff_aid5='W1 female friend 5';
datalines;
1001 58 1011 1005 1013 2001 1002 1003 1018 1004 1012 1019
1002 58 . 1017 1007 . 1003 1014 1014 1003 1008 1003
1003 58 1018 1014 1002 1019 1004 1008 2001 2001 1019 1002
1004 58 1019 1019 1013 1002 1008 1002 1018 1005 1010 1014
1005 58 . 1018 1004 1019 1010 1018 2002 1006 1004 1019
1006 58 1019 2001 1007 1012 1004 1018 . 1003 1019 1002
1007 58 1020 . 1016 2002 1018 1014 1011 1015 1019 1015
1008 58 1012 1010 . 1006 . . 1003 1019 1010 1017
1009 58 1016 1011 . 1015 1010 1020 1003 1004 1017 1014
1010 58 1006 1011 1005 1016 1014 1002 2002 1003 1018 1019
1011 58 . . . 1012 1020 1016 1019 1015 1003 1003
1012 58 1009 1016 . 2002 1003 1002 . . 1010 2001
1013 58 1019 2002 1015 1010 . . 2002 1012 1001 1015
1014 58 1012 1006 1020 1004 1016 1002 1007 1010 1005 .
1015 58 1008 1013 1013 1016 1003 1006 . 1013 1018 1009
1016 58 1005 1014 1018 1009 . 1014 1012 2002 1013 1008
1017 58 1005 1003 1006 1005 1008 2002 1008 1001 1016 1019
1018 58 1006 1009 1010 1001 1005 1014 . 1012 1020 1019
1019 58 1011 1005 . 1017 1020 2001 2002 . 1002 1015
1020 58 2002 1018 1013 1013 1013 1013 1004 1016 2001 1013
;
run;
*wave 1;
data friend1;set w1;keep id scid w1mf_aid1-w1mf_aid5 w1ff_aid1-w1ff_aid5;
run;

data f1s58;set friend1;if scid=058 then output f1s58;run;
data f1s58;set f1s58;drop scid;run;
proc transpose data=f1s58 out=f1s58long;by id;run;
data f1s58long;set f1s58long;drop _label_ _name_;rename col1=alter;run;
data f1s58long;set f1s58long;if alter ne .;run;
data f1s58long2; set f1s58long; drop id; rename alter=id;run;
proc sort data=f1s58long nodupkey out=f1s58long3;by id;run;
proc sort data=f1s58long2 nodupkey;by id;run;
data f1s58long4;merge f1s58long2(in=long2x) f1s58long3(in=long3x);by id;long2=long2x;long3=long3x;run;
proc sort data=f1s58long4 nodupkey;by id;run;
proc sort data=f1s58long4;by long3;run; *0s are alters who are not egos;

*exclude dyadic nominations in which alters are not egos;

data f1s58long5;set f1s58long4; if alter=.; run;
data f1s58long5;set f1s58long5;drop alter long2 long3;rename id=alter;run;
data f1s58long5;set f1s58long5;label alter='alter';run;

proc sort data=f1s58long4;by alter;run;
proc sort data=f1s58long5;by alter;run;
data f1s58long6;merge f1s58long4 (in=long4x) f1s58long5 (in=long5x);by alter;long4=long4x;long5=long5x;run;

proc sort data=f1s58long6 nodupkey;by id alter;run;

data f1s58long6;set f1s58long6;if long4=1 and long5=1 then dropv=1;else dropv=0;run;
proc freq data=f1s58long6;table long4*long5;run;
proc freq data=f1s58long6;table long3;run;
data f1s58long7;set f1s58long6;if dropv=0;run;
data f1s58long7;set f1s58long7;if alter ne .;run;
data f1s58long7;set f1s58long7;if id ne .;run;
proc sort data=f1s58long7;by id;run;

*match with original dyadic nominations;
proc sort data=f1s58long7 nodupkey out=f1s58long8;by alter;run;
data f1s58long8;set f1s58long8;keep alter;run;
proc sort data=f1s58long;by alter;run;
data f1s58arc;merge f1s58long (in=longarcx) f1s58long8 (in=long8x);by alter;longarc=longarcx;long8=long8x;run;
proc freq data=f1s58arc;table longarc*long8;run;
data f1s58arc;set f1s58arc;if longarc=1 and long8=1;run;
proc sort data=f1s58arc nodupkey out=f1s58check;by id;run;

