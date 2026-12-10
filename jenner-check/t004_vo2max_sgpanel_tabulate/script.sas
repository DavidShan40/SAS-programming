DATA VO2max;
SET RCT;
VO2MAXV00_04 = VO2MAXV04 - VO2MAXV00;
VO2MAXV00_08 = VO2MAXV08 - VO2MAXV00;
VO2MAXV00_16 = VO2MAXV16 - VO2MAXV00;
VO2MAXV00_24 = VO2MAXV24 - VO2MAXV00;
run;

* 2b;
* data sort by GroupNum;
proc sort DATA = VO2max OUT=VO2max_sort;
BY GroupNum;
RUN;

* change the display of GroupNum variable;
proc Format;
value Group_Num
 	1 = 'Control'
 	2 = 'LALI'
 	3 = 'HALI'
	4 = 'HAHI';
run;

data VO2max_sort;
set VO2max_sort;
IF VO2MAXV00_24 ^= . then Nobs = 1;
	else Nobs = 0;
run;
	
PROC SGPANEL DATA=VO2max_sort;
PANELBY SEX;
format GroupNum Group_Num.; * change the display of GroupNum variable;
VBOX VO2MAXV00_24 / category = GroupNum;
ROWAXIS VALUES=(-1 to 1.5 by 0.5) GRID label = "24-week change in VO2max (L/min)";
COLAXIS label = "Treatment Group";
REfline 0 / axis=y LINEATTRS=(PATTERN=dot COLOR=red);
colaxistable Nobs/ STAT = SUM;
RUN;

* 2(c);

* data sort by GroupNum and SEX;
proc sort DATA = VO2max_sort OUT=VO2max_sort;
BY descending SEX GROUPNum;
RUN;

PROC TABULATE DATA=VO2max_sort ORDER=DATA;
format GroupNum Group_Num.; * change the display of GroupNum variable;
class GROUPNum SEX;
VAR VO2MAXV00 VO2MAXV00_04 VO2MAXV00_08 VO2MAXV00_16 VO2MAXV00_24;
TABLE ((ALL="Overall" SEX="By Sex") * (VO2MAXV00 VO2MAXV00_04 VO2MAXV00_08 VO2MAXV00_16 VO2MAXV00_24)),
	(ALL="Total" * N(GROUPNum)* (N MEAN STD = "SE")) / box="VO2max (L/min)" MISSTEXT='NA';
LABEL GROUPNum = 'Treatment Group'
	VO2MAXV00 = 'Baseline'
	VO2MAXV00_04 = 'Change at 4 weeks'
	VO2MAXV00_08 = 'Change at 8 weeks'
	VO2MAXV00_16 = 'Change at 16 weeks'
	VO2MAXV00_24 = 'Change at 24 weeks';
footnote "SE-Standard Error, LALI-low amount at low intensity, HALI-low amount at low intensity, HAHI-high amount at high intensity, NA-not assessed";
run;
* after question 2, before 3.1, delete footnote for further output;
footnote;
