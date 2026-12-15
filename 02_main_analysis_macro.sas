* ITSA Macro for single- and multi-interrupted time series analysis (SITSA and MITSA);
* Program written by: Dr. Joseph M. Caswell;

* Entry fields;
* Model = sitsa or mitsa (for single- or multi-series analyses);
* Dataset = dataset containing time series to be analyzed;
* Outcome = outcome variable for ITS model (treatment series for MITSA);
* Outcome2 = outcome variable for control series (only required for MITSA);
* Time = variable indicating time;
* Interrupt = value of first time point after interruption/intervention;
* Lag = lag length for autocorrelation of series;

%macro itsa(model=, dataset=, outcome=, outcome2=, time=, interrupt=, lag=);

%if (&model=sitsa) %then %do;
	* Create SITSA dummy variables;
	data sitsa_vars;
		set &dataset;
		t=_n_;
		if &time<&interrupt then x=0;
		else x=1;
		if &time<&interrupt then tx=0;
		else tx+1;
		keep &time &outcome t x tx;
	run;

	* Compute lag+1 for proc model;
	%let lagl=%eval(&lag + 1);

	* If lag is set to 0 or missing then conduct SITSA with OLS regression;
	* If lag>0 then conduct SITSA with OLS regression + Newey-West standard errors;
	%if (&lag<1) %then %do;
		ods output ParameterEstimates=sitsa_stat TestResults=sitsa_stat2 CovB=sitsa_covar;
		proc model data=sitsa_vars;
			parms b0 b1 b2 b3;
			&outcome = b0+(b1*t)+(b2*x)+(b3*tx);
			fit &outcome / covb;
			test b1+b3;
		run; quit;
	%end;
	%else %do;
		ods output ParameterEstimates=sitsa_stat TestResults=sitsa_stat2 CovB=sitsa_covar;
		proc model data=sitsa_vars;
			parms b0 b1 b2 b3;
			&outcome = b0+(b1*t)+(b2*x)+(b3*tx);
			fit &outcome / covb gmm kernel=(bart,&lagl,0) vardef=n;
			test b1+b3;
		run; quit;
	%end;

	* Produce tables for model coefficients;
	data sitsa_stat;
		set sitsa_stat;
		keep parameter estimate stderr probt;
		rename probt=prob;
	run;
	data sitsa_stat2;
		set sitsa_stat2;
		keep label probchisq;
		rename label=parameter probchisq=prob;
	run;

	* Append stats from outputs;
	data sitsa_stat;
		set sitsa_stat sitsa_stat2;
	run;

	* Calculate and save sum of b1+b3 coefficients;
	proc means data=sitsa_stat(where=(parameter='b1' or parameter='b3')) sum noprint;
		output out=b1b3_est sum= / autoname;
		var estimate;
	run;

	* Save sum to macro variable;
	data _null_;
		set b1b3_est;
		call symputx("Sum", Estimate_Sum);
	run;

	* Add sum as b1+b3 parameter estimate;
	data sitsa_stat;
		set sitsa_stat;
		if parameter='b1+b3' then estimate=&Sum;
	run;

	* Save covariance to macro variable;
	data _null_;
		set sitsa_covar;
		if parameter='b3' then call symputx("Covar", b1);
	run;
	
	* Save b1 and b3 standard errors as macro variables;
	data _null_;
		set sitsa_stat;
		if parameter='b1' then call symputx("SE_1", StdErr);
		if parameter='b3' then call symputx("SE_3", StdErr);
	run;

	* Calculate b1+b3 standard error;
	%let sum_se=%sysfunc(sqrt(&SE_1.**2+&SE_3.**2+2*&Covar.));

	* Add b1+b3 standard error;
	* Calculate 95% confidence intervals for all results;
	data sitsa_stat;
		set sitsa_stat;
		if parameter='b1+b3' then StdErr=&sum_se;
		CI_LL=(estimate-1.96*StdErr);
		CI_UL=(estimate+1.96*StdErr);
	run;

	* Calculate residual/predicted values;
	data _null_;
		set sitsa_stat;
		if parameter='b0' then call symputx("b0", Estimate);
		if parameter='b1' then call symputx("b1", Estimate);
		if parameter='b2' then call symputx("b2", Estimate);
		if parameter='b3' then call symputx("b3", Estimate);
	run;
	data sitsa_vars;
		set sitsa_vars;
		pred=&b0+(&b1*t)+(&b2*x)+(&b3*tx);
		res=(&outcome-pred);
	run;

	* Print coefficient estimates;
	proc print data=sitsa_stat;
		id parameter;
	run;

	* Define plot characteristics;
	symbol1 color=black line=1 interpol=join value=star;
	symbol2 color=black line=1 interpol=join value=dot;                                                                                                     
	axis1 label=('Time') offset=(1,1);
	axis2 label=('Outcome') offset=(0,0);
	legend1 label=('Phase:') value=('Pre-Policy' 'Post-Policy');
	pattern1 color=gray;
	pattern2 color=black;

	* Produce 2x plots;
	proc gplot data=sitsa_vars;                                                                                                                 
   		plot &outcome*t = x / haxis=axis1 vaxis=axis2 cvref=black legend=legend1;
	run; quit;
	proc gplot data=sitsa_vars;                                                                                                                 
   		plot &outcome*t = x / areas=2 haxis=axis1 vaxis=axis2 cvref=black legend=legend1;
	run; quit;

	* Delete additional datasets;
	proc datasets library=work noprint;
   		delete sitsa_stat sitsa_stat2 b1b3_est sitsa_covar;
	run; quit;

%end;

%else %if (&model=mitsa) %then %do;
	* Split treatment/control series into separate datasets;
	data mitsa_treat;
		set &dataset;
		keep &time &outcome;
		rename &outcome=rates;
	run;
	data mitsa_control;
		set &dataset;
		keep &time &outcome2;
		rename &outcome2=rates;
	run;

	* Create MITSA dummy variables for treatment series;
	data mitsa_treat;
		set mitsa_treat;
		t=_n_;
		if &time<&interrupt then x=0;
		else x=1;
		if &time<&interrupt then tx=0;
		else tx+1;
		z=1;
		zt=_n_;
		if &time<&interrupt then zx=0;
		else zx=1;
		if &time<&interrupt then ztx=0;
		else ztx+1;
	run;

	* Create MITSA dummy variables for control series;
	data mitsa_control;
		set mitsa_control;
		t=_n_;
		if &time<&interrupt then x=0;
		else x=1;
		if &time<&interrupt then tx=0;
		else tx+1;
		z=0;
		zt=0;
		zx=0;
		ztx=0;
	run;

	* Copy treatment series for appending control series;
	data mitsa_vars;
		set mitsa_treat;
	run;

	* Append control data to end of treatment data;
	data mitsa_vars; 
		set mitsa_vars mitsa_control;
	run;

	* Compute lag+1 for proc model;
	%let lagl=%eval(&lag + 1);

	* If lag is set to 0 or missing then conduct MITSA with OLS regression;
	* If lag>0 then conduct MITSA with OLS regression + Newey-West standard errors;
	%if (&lag<1) %then %do;
		ods output ParameterEstimates=mitsa_stat;
		proc model data=mitsa_vars;
			parms b0 b1 b2 b3 b4 b5 b6 b7;
			rates = b0+(b1*t)+(b2*x)+(b3*tx)+(b4*z)+(b5*zt)+(b6*zx)+(b7*ztx);
			fit rates / covb;
		run; quit;
	%end;
	%else %do;
		ods output ParameterEstimates=mitsa_stat;
		proc model data=mitsa_vars;
			parms b0 b1 b2 b3 b4 b5 b6 b7;
			rates = b0+(b1*t)+(b2*x)+(b3*tx)+(b4*z)+(b5*zt)+(b6*zx)+(b7*ztx);
			fit rates / covb gmm kernel=(bart,&lagl,0) vardef=n;
		run; quit;
	%end;

	* Format coefficients output;
	* Calculate 95% confidence intervals;
	data mitsa_stat;
		set mitsa_stat;
		CI_LL=(estimate-1.96*StdErr);
		CI_UL=(estimate+1.96*StdErr);
		keep parameter estimate stderr probt CI_LL CI_UL;
	run;

	* Calculate residual/predicted values;
	data _null_;
		set mitsa_stat;
		if parameter='b0' then call symputx("b0", Estimate);
		if parameter='b1' then call symputx("b1", Estimate);
		if parameter='b2' then call symputx("b2", Estimate);
		if parameter='b3' then call symputx("b3", Estimate);
		if parameter='b4' then call symputx("b4", Estimate);
		if parameter='b5' then call symputx("b5", Estimate);
		if parameter='b6' then call symputx("b6", Estimate);
		if parameter='b7' then call symputx("b7", Estimate);
	run;
	data mitsa_vars;
		set mitsa_vars;
		pred=&b0+(&b1*t)+(&b2*x)+(&b3*tx)+(&b4*z)+(&b5*zt)+(&b6*zx)+(&b7*ztx);
		res=(rates-pred);
	run;

	* Print coefficient estimates;
	proc print data=mitsa_stat;
		id parameter;
	run;

	* Define control plot characteristics;
	symbol1 color=black line=1 interpol=join value=star;
	symbol2 color=black line=1 interpol=join value=dot;                                                                                                     
	axis1 label=('Time') offset=(1,1);
	axis2 label=('Outcome') offset=(0,0);
	legend1 label=('Control Series:') value=('Pre-Policy' 'Post-Policy');

	* Produce control plot;
	proc gplot data=mitsa_vars;
   		plot rates*t=x  / haxis=axis1 vaxis=axis2 cvref=black legend=legend1;
   		where z=0;
	run; quit;

	* Define treatment plot characteristics;
	symbol1 color=black line=1 interpol=join value=star;
	symbol2 color=black line=1 interpol=join value=dot;                                                                                                     
	axis1 label=('Time') offset=(1,1);
	axis2 label=('Outcome') offset=(0,0);
	legend1 label=('Treatment Series:') value=('Pre-Interruption' 'Post-Interruption');

	* Produce control plot;
	proc gplot data=mitsa_vars;
   		plot rates*t=x  / haxis=axis1 vaxis=axis2 cvref=black legend=legend1;
   		where z=1;
	run; quit;

	* Define overlay plot characteristics;
	symbol1 color=black line=2 interpol=join value=star;
	symbol2 color=black line=1 interpol=join value=dot;                                                                                                     
	axis1 label=('Time') offset=(1,1);
	axis2 label=('Outcome') offset=(0,0);
**** CHANGE LABELS IN FIGURE HERE! ;
	*legend1 label=('Series:') value=('Black' 'White');
	*legend1 label=('Series:') value=('Hispanic' 'White');
	*legend1 label=('Series:') value=('Hispanic' 'Black');
	 legend1 label=('Series:') value=('Tramadol' 'Opioids');


	* Produce overlay plot;
	proc gplot data=mitsa_vars;
   		plot rates*t=z  / haxis=axis1 vaxis=axis2 cvref=black legend=legend1;
	run; quit;

	* Delete additional datasets;
	proc datasets library=work noprint;
   		delete mitsa_stat mitsa_treat mitsa_control;
	run; quit;

%end;

%mend;
