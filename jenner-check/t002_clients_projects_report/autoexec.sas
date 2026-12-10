/* cap input rows for the captured run */
options obs=100;

/* small sample of the clients / projects / time tables the script reads */
libname mylib "./";
data mylib.clients;
  input LastName :$12. FirstName :$12. @@;
  datalines;
Adams Ann Baker Bob Baker Bob Chen Cara Davis Dan Evans Eve Evans Eve Fox Finn
;
run;
data mylib.projects;
  input ProjectID LastName :$12. FirstName :$12. Title :$20.;
  datalines;
1 Adams Ann Website
2 Baker Bob Audit
3 Chen Cara Survey
4 Chen Cara Dashboard
5 Davis Dan Migration
6 Fox Finn Training
;
run;
data mylib.time;
  input ProjectID date :date9. hours;
  format date date9.;
  datalines;
1 02JAN2020 7.5
1 03JAN2020 6
2 10JAN2020 8
2 15JAN2020 7.5
3 05FEB2020 4
4 06FEB2020 7.5
4 20FEB2020 7.5
5 01MAR2020 3
6 09MAR2020 5
6 12MAR2020 7.5
;
run;
