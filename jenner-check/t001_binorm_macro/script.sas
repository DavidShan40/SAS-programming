*4(a);
%macro binorm(mux = 0, muy = 0, stdx = 1, stdy = 1, rho = 0, seed = 0, n = 100,
    sims = 1, outdata = binorm, plot = 'N');
data &outdata;
call STREAMINIT(&seed);
do simnum = 1 to &sims;
	do n = 1 to &n;
		x = rand('NORMAL', &mux, &stdx);
		y = rand('NORMAL', &muy, &stdy);
		y = &rho * x + sqrt(1 - &rho ** 2) * y;
		output;
	end;
end;
drop n;

* create scatter plots;
%local n mux muy stdx stdy rho n sims;

if (substr(&plot,1,1) = 'Y' | substr(&plot,1,1) = 'y') then do;
call execute("title 'Plot of y vs. x';");
call execute("title2 'n=&n, X~N(&mux, &stdx), Y~N(&muy, &stdy), corr(x, y) = &rho';");
call execute("PROC SGPLOT DATA=&outdata;");
call execute("SCATTER X=x Y=y;");
call execute("BY simnum;");
call execute("run;");
end;
run;
%mend binorm;

* make sure file name for simulation and proc corr are the same;
%let binorm = %str(binorm); 
* change graph setting for all plots;
%let plot = %str('Yaaaa'); 

* try a couple of settings;
*1);
%binorm(n = 100000, outdata = &binorm, plot = &plot);

proc corr data = &binorm SPEARMAN PEARSON;
VAR x y;
run;
* from Pearson Correlation Coefficients, for the first setting with default, 
the generated estimates are close to my parameter settings, since they are both close to 0.;

*2);

%binorm(n = 100000, sims = 2, outdata = &binorm,plot = &plot);

proc corr data = &binorm SPEARMAN PEARSON;
VAR x y;
run;
* from Pearson Correlation Coefficients, for the second setting with sims = 2, 
the generated estimates are close to my parameter settings, since they are both close to 0.;

*3);

%binorm(rho = 0.2,n = 100000, outdata = &binorm,plot = &plot);

proc corr data = &binorm SPEARMAN PEARSON;
VAR x y;
run;
* from Pearson Correlation Coefficients, for the third setting with rho = 0.2, 
the generated estimates are close to my parameter settings, since they are both close to 0.2.;

* From above, when x and y are standard normal variables, 
the generated estimates are close to my parameter settings.;

*default settings except turn the plot option,
run for correlations 0, 0.2, 0.5 and 0.9 respectively;
%binorm(rho = 0, plot = &plot);
%binorm(rho = 0.2, plot = &plot);
%binorm(rho = 0.5, plot = &plot);
%binorm(rho = 0.9, plot = &plot);
*five simulations of sample size 50 with plots for correlations 0 and 0.2;
%binorm(n = 50, sims = 5, rho = 0, plot = &plot);
%binorm(n = 50, sims = 5, rho = 0.2, plot = &plot);

* compare with the scatter plots between correlation is 0 or 0.2. 
When correlation is 0, it looks like there is no relationship between x and y.
When correlation is 0.2, though it still looks like a random pattern, 
the relationship between x and y is closer than when correlation is 0.

