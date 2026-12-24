/* Mock of the tracker data: 40 youths with the columns this excerpt reads */
data temp;
input id licenselevel tfa racegrp ikint1 :date9. date_of_birth :date9.;
format ikint1 date_of_birth date9.;
age = (ikint1-date_of_birth)/365.25;
datalines;
1 1 1 2 14Mar2013 21May1996
2 1 1 2 13Oct2011 16Jun1994
3 1 2 3 21Aug2012 31Jan1996
4 3 1 1 17Apr2011 24Jul1996
5 2 1 3 02Jun2007 12May1993
6 2 1 2 12Mar2013 27Aug1995
7 3 2 2 15Sep2014 31Jan1997
8 1 2 1 23Nov2007 15Mar1993
9 1 2 3 13Jan2011 13Jun1995
10 3 2 3 14Oct2012 20Dec1994
11 2 1 2 20Mar2010 28Oct1996
12 3 1 3 18Aug2012 31Oct1994
13 3 1 3 24Jun2011 04Sep1996
14 2 2 1 12Jan2010 10May1993
15 1 2 1 30Apr2009 21Apr1995
16 2 2 2 24Sep2006 01Sep1993
17 2 2 3 23Nov2011 26Jul1994
18 1 2 1 08Mar2007 07Jun1993
19 1 1 2 02Jan2012 21Aug1994
20 1 1 2 13Dec2009 05Oct1994
21 2 2 2 13Sep2012 02Dec1995
22 1 2 2 24Dec2010 23Jul1996
23 2 2 3 04Mar2012 13Sep1994
24 1 2 3 16Apr2008 07Oct1994
25 3 1 1 15Mar2012 21Jul1996
26 2 2 3 24Aug2012 18Dec1996
27 1 1 3 20Jun2008 13Feb1993
28 3 2 2 08Oct2013 28Apr1996
29 1 2 1 14Feb2010 03Oct1994
30 2 2 1 03May2010 25Feb1993
31 2 1 3 19Dec2008 06Jul1994
32 1 2 3 21Jan2010 30Nov1996
33 3 2 2 26May2011 14Oct1996
34 1 1 2 11Jun2011 24Aug1996
35 2 2 1 03Jun2007 05Sep1993
36 1 2 3 03Jul2009 11Jan1994
37 3 1 3 13Feb2012 09Dec1994
38 2 2 3 03Jan2011 10Jul1994
39 3 2 2 04Dec2012 10May1995
40 1 2 1 15Oct2007 13Feb1994
;
run;
data trackertemp;set temp;run;

proc freq data=temp;
table racegrp*tfa / chisq;
run;

/*Age*/
/*Which date should be used at the other end*/
data trackertemp;
set trackertemp;
age = (ikint1-date_of_birth)/365.25;
run;

proc anova data=trackertemp;
class licenselevel;
model age=licenselevel;
means licenselevel;
run;


proc glm data=temp;
class licenselevel;
model age=licenselevel;
means licenselevel;
run;
quit;

/*Compare Full vs. partially*/
data temp;
set temp;
age = (ikint1-date_of_birth)/365.25;
run;
proc ttest data=temp;
class tfa;
var age;
run;

/*Compare full vs. non*/
data temp;
set temp;
age = (ikint1-date_of_birth)/365.25;
run;
proc ttest data=temp;
class tfa;
var age;
run;
