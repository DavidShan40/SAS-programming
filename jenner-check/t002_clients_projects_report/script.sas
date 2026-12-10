%let path=./;
* 3.1;
libname mylib "&path.";
proc sort DATA = mylib.clients OUT=cilents NODUPKEY;
BY LastName Firstname;
RUN;
* when sort clients, 2 records found and removed from the dataset (from 173 to 171);

proc sort DATA = mylib.projects OUT=projects NODUPKEY;
BY ProjectID;
RUN;
* when sort projects, 0 records found and removed from the dataset;

* 3.2;
proc means data=mylib.time Noprint NWAY;
var date hours;
class ProjectID;
output out = time_summary MAX(date)= MIN(date)= SUM(hours)=/ AUTONAME;
run;

data projects;
set time_summary;
MERGE projects (IN=in1) time_summary (IN=in2);
by ProjectID;
drop _TYPE_ _FREQ_;
if in2 =1;
output;
run;

title 'question 3.2';
proc print data = projects;
run;

* 3.3;
proc means data=projects Noprint NWAY;
var ProjectID hours_Sum;
class LastName Firstname;
output out = projects_summary N(ProjectID)= SUM(hours_Sum)= / AUTONAME;
run;

data clients;
set projects_summary;
MERGE mylib.clients (IN=in1) projects_summary (IN=in2);
by LastName Firstname;
if in2 =1;
output;
drop _TYPE_ _FREQ_;
run;

title 'question 3.3';
proc print data = clients;
run;

* 3.4;
* client.html;
DATA _NULL_;
   SET clients;
   FILE "&path.Clients.html";
   format days 8.1;
   days = round(hours_Sum_Sum/7.5, 0.1);
   IF _N_ = 1 THEN PUT '<b><h1 ALIGN=CENTER> Client Report </h1></b>';
   PUT '<a href="Projects.html#'Lastname FirstName +(-1)'"> '
   	   LastName +(-1) ', ' FirstName '</a> 'ProjectID_N 
   	   'project(s) totaling ' days 'days.' 
       '<br> ';
RUN;

* Projects.html;
proc sort DATA = projects;
BY LastName FirstName;
RUN;

DATA _NULL_;
   SET projects;
   FILE "&path.Projects.html";
   if missing(Lastname) | missing(FirstName) then delete;
   format days 8.1 date_Min date_Max WORDDATE.;
   days = round(hours_Sum/7.5, 0.1);
   IF _N_ = 1 THEN PUT '<b><h1 ALIGN=CENTER> Projects by Client </h1></b>';
   BY Lastname FirstName; 
   * only put name when it's the 1st occurance;
   IF first.Lastname & first.FirstName THEN PUT 
   	   '<a name="'Lastname FirstName +(-1) '"></a>'/
   	   '<h2>'Lastname +(-1) ', ' FirstName '</h2>';
   PUT '<b>' Title +(-1) ': </b>' days 'days between ' 
       date_Min 'and ' date_Max +(-1) ".<br> <br>" /;
run;

