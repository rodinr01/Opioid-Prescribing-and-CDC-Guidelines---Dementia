/* 
Rebecca Rodin 
SAS code to run ITS analysis for subjects with dementia. Estimates have been weighted using the 
Cost Supplement survey weights. 

Data files where constructed for two cohorts: subjects with a restricted definition for chronic pain and those identified with any pain
  CHRONIC
  ALL    

The ITS analysis was run for 6 variations:
1) 2010-2022 with the CDC guideline set at March 2016
2) 2010-2020 with the CDC guideline set at March 2016
3) 2010-2019 with the CDC guideline set at March 2016
4) 2010-2022 with the CDC guideline set at December 2015 
5) 2010-2020 with the CDC guideline set at December 2015
6) 2010-2019 with the CDC guideline set at December 2015

*/ 


*****************************************************************************************************
*****************************************************************************************************
* 1) ITS for CHRONIC  ;
data tsw_pme ; set CHRONIC ; 
     by year qtr ;
     time=_N_;  
	 if time > 21 then I = 1 ; else I = 0 ; * march 2016  ;
	 if time <=21 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_20 ; set CHRONIC ; 
     if year < 2021 ;
     by year qtr ;
     time=_N_;  
	 if time > 21 then I = 1 ; else I = 0 ; * march 2016  ;
	 if time <=21 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_19 ; set CHRONIC ; 
     if year < 2020 ;
     by year qtr ;
     time=_N_;  
	 if time > 21 then I = 1 ; else I = 0 ; * march 2016  ;
	 if time <=21 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_alt ; set CHRONIC ; 
     by year qtr ;
     time=_N_;  
	 if time > 19 then I = 1 ; else I = 0 ; * dec 2015  ;
	 if time <=19 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_20_alt ; set CHRONIC ; 
     if year < 2021 ;
     by year qtr ;
     time=_N_;  
	 if time > 19 then I = 1 ; else I = 0 ; * dec 2015  ;
	 if time <=19 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_19_alt ; set CHRONIC ; 
     if year < 2020 ;
     by year qtr ;
     time=_N_;  
	 if time > 19 then I = 1 ; else I = 0 ; * dec 2015  ;
	 if time <=19 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;

* ITS ;
ods word file="LIBNAME\mcbs_itsW_CHRONIC.docx";
title "CHRONIC ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ";
proc print data = tsw_pme ; var _all_ ; run ;
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme, outcome=&rate., time=time, interrupt=21, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "CHRONIC SUBJECTS WITH DEMENTIA: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "CHRONIC SUBJECTS WITH DEMENTIA: Routine opioids") ; 
%itse(rate_tramadol, "CHRONIC SUBJECTS WITH DEMENTIA: Tramadol") ;
%itse(rate_bupr,     "CHRONIC SUBJECTS WITH DEMENTIA: Burprenorphine") ; 
ods word close ;

* ITS - 2010-2020;
ods word file="LIBNAME\mcbs_itsW_20_CHRONIC.docx";
title "CHRONIC ALL SUBJECTS WITH DEMENTIA (WEIGHTED) - 2010-2020";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_20 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_20 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'J:\Geriatrics\Geri\MCBSProject\Projects\Rodin_P01_Supplement\code\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_20, outcome=&rate., time=time, interrupt=21,lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "CHRONIC SUBJECTS WITH DEMENTIA: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "CHRONIC SUBJECTS WITH DEMENTIA: Routine opioids") ; 
%itse(rate_tramadol, "CHRONIC SUBJECTS WITH DEMENTIA: Tramadol") ;
%itse(rate_bupr,     "CHRONIC SUBJECTS WITH DEMENTIA: Burprenorphine") ;
ods word close ;

* ITS - 2010-2019 ;
ods word file="LIBNAME\mcbs_itsW_19_CHRONIC.docx";
title "CHRONIC ALL SUBJECTS WITH DEMENTIA (WEIGHTED) - 2010-2019";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_19 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_19 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_19, outcome=&rate., time=time, interrupt=21, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "CHRONIC SUBJECTS WITH DEMENTIA: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "CHRONIC SUBJECTS WITH DEMENTIA: Routine opioids") ; 
%itse(rate_tramadol, "CHRONIC SUBJECTS WITH DEMENTIA: Tramadol") ;
%itse(rate_bupr,     "CHRONIC SUBJECTS WITH DEMENTIA: Burprenorphine") ;
ods word close ;

* ITS - alternative date ;
ods word file="LIBNAME\mcbs_itsW_alt_CHRONIC.docx";
title "CHRONIC ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ALTERNATIVE DATE ";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_alt, outcome=&rate., time=time, interrupt=19, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Routine opioids") ; 
%itse(rate_tramadol, "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Tramadol") ;
%itse(rate_bupr,     "CHRONIC SUBJECTS WITH DEMENTIA: Burprenorphine") ;
ods word close ;

* ITS - alternative date - < 2020 ;
ods word file="LIBNAME\mcbs_itsW_alt_20_CHRONIC.docx";
title "CHRONIC ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ALTERNATIVE DATE ";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_20_alt  n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_20_alt  n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_20_alt , outcome=&rate., time=time, interrupt=19, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Routine opioids") ; 
%itse(rate_tramadol, "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Tramadol") ;
%itse(rate_bupr,     "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Burprenorphine") ;
ods word close ;


* ITS - alternative date ;
ods word file="LIBNAME\mcbs_itsW_alt_19_CHRONIC.docx";
title "CHRONIC ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ALTERNATIVE DATE ";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_19_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_19_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_19_alt , outcome=&rate.,  time=time,interrupt=19,lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Routine opioids") ; 
%itse(rate_tramadol, "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Tramadol") ;
%itse(rate_bupr,     "CHRONIC SUBJECTS WITH DEMENTIA ALT DATE: Burprenorphine") ;
ods word close ;






*****************************************************************************************************
*****************************************************************************************************
* 13) IT ALL OPIOID PRESCRIPTIONS Exclude carry overs - WEIGHTED ;
data tsw_pme ; set ALL ; 
     by year qtr ;
     time=_N_;  
	 if time > 21 then I = 1 ; else I = 0 ; * march 2016  ;
	 if time <=21 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_20 ; set ALL ; 
     if year < 2021 ;
     by year qtr ;
     time=_N_;  
	 if time > 21 then I = 1 ; else I = 0 ; * march 2016  ;
	 if time <=21 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_19 ; set ALL ; 
     if year < 2020 ;
     by year qtr ;
     time=_N_;  
	 if time > 21 then I = 1 ; else I = 0 ; * march 2016  ;
	 if time <=21 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_alt ; set ALL ; 
     by year qtr ;
     time=_N_;  
	 if time > 19 then I = 1 ; else I = 0 ; * dec 2015  ;
	 if time <=19 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_20_alt ; set ALL ; 
     if year < 2021 ;
     by year qtr ;
     time=_N_;  
	 if time > 19 then I = 1 ; else I = 0 ; * dec 2015  ;
	 if time <=19 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;
data tsw_pme_19_alt ; set ALL ; 
     if year < 2020 ;
     by year qtr ;
     time=_N_;  
	 if time > 19 then I = 1 ; else I = 0 ; * dec 2015  ;
	 if time <=19 then time_after = 0 ; else time_after+1 ; 
	 if rate_bupr = . then rate_bupr = 0 ;
	 if N_bupr = . then N_bupr = 0 ;
	 label rate_opi_all     = "All opioids: routine, tramadol, burprenorphine"
           rate_opioids     = "Opioids unweighted rate"
           rate_tramadol    = "Tramadol unweighted rate" 
           rate_bupr        = "Buprenorphine unweighted rate" 
           rate_antic       = "Anticonvulsants unweighted rate"
           rate_ssri        = "SSRIs unweighted rate" ;
     run ;

* ITS ;
ods word file="LIBNAME\mcbs_itsW_ALL.docx";
title "ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ";
proc print data = tsw_pme ; var _all_ ; run ;
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme, outcome=&rate., time=time, interrupt=21, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "SUBJECTS WITH DEMENTIA: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "SUBJECTS WITH DEMENTIA: Routine opioids") ; 
%itse(rate_tramadol, "SUBJECTS WITH DEMENTIA: Tramadol") ;
%itse(rate_bupr,     "SUBJECTS WITH DEMENTIA: Burprenorphine") ;
%itse(rate_antic,    "SUBJECTS WITH DEMENTIA: Anticonvulsants") ;
%itse(rate_ssri,     "SUBJECTS WITH DEMENTIA: SSRIs") ; 
ods word close ;

* ITS - 2010-2020;
ods word file="LIBNAME\mcbs_itsW_20_ALL.docx";
title "ALL SUBJECTS WITH DEMENTIA (WEIGHTED) - 2010-2020";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_20 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_20 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_20, outcome=&rate., time=time, interrupt=21,lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "SUBJECTS WITH DEMENTIA: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "SUBJECTS WITH DEMENTIA: Routine opioids") ; 
%itse(rate_tramadol, "SUBJECTS WITH DEMENTIA: Tramadol") ;
%itse(rate_bupr,     "SUBJECTS WITH DEMENTIA: Burprenorphine") ;
%itse(rate_antic,    "SUBJECTS WITH DEMENTIA: Anticonvulsants") ;
%itse(rate_ssri,     "SUBJECTS WITH DEMENTIA: SSRIs") ; 
ods word close ;

* ITS - 2010-2019 ;
ods word file="LIBNAME\mcbs_itsW_19_ALL.docx";
title "ALL SUBJECTS WITH DEMENTIA (WEIGHTED) - 2010-2019";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_19 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_19 n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_19, outcome=&rate., time=time, interrupt=21, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "SUBJECTS WITH DEMENTIA: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "SUBJECTS WITH DEMENTIA: Routine opioids") ; 
%itse(rate_tramadol, "SUBJECTS WITH DEMENTIA: Tramadol") ;
%itse(rate_bupr,     "SUBJECTS WITH DEMENTIA: Burprenorphine") ;
%itse(rate_antic,    "SUBJECTS WITH DEMENTIA: Anticonvulsants") ;
%itse(rate_ssri,     "SUBJECTS WITH DEMENTIA: SSRIs") ; 
ods word close ;

* ITS - alternative date ;
ods word file="LIBNAME\mcbs_itsW_alt_ALL.docx";
title "ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ALTERNATIVE DATE ";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_alt, outcome=&rate., time=time, interrupt=19, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "SUBJECTS WITH DEMENTIA ALT DATE: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "SUBJECTS WITH DEMENTIA ALT DATE: Routine opioids") ; 
%itse(rate_tramadol, "SUBJECTS WITH DEMENTIA ALT DATE: Tramadol") ;
%itse(rate_bupr,     "SUBJECTS WITH DEMENTIA ALT DATE: Burprenorphine") ;
%itse(rate_antic,    "SUBJECTS WITH DEMENTIA ALT DATE: Anticonvulsants") ;
%itse(rate_ssri,     "SUBJECTS WITH DEMENTIA ALT DATE: SSRIs") ; 
ods word close ;

* ITS - alternative date - < 2020 ;
ods word file="LIBNAME\mcbs_itsW_alt_20_ALL.docx";
title "ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ALTERNATIVE DATE ";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_20_alt  n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_20_alt  n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_20_alt , outcome=&rate., time=time, interrupt=19, lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "SUBJECTS WITH DEMENTIA ALT DATE: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "SUBJECTS WITH DEMENTIA ALT DATE: Routine opioids") ; 
%itse(rate_tramadol, "SUBJECTS WITH DEMENTIA ALT DATE: Tramadol") ;
%itse(rate_bupr,     "SUBJECTS WITH DEMENTIA ALT DATE: Burprenorphine") ;
%itse(rate_antic,    "SUBJECTS WITH DEMENTIA ALT DATE: Anticonvulsants") ;
%itse(rate_ssri,     "SUBJECTS WITH DEMENTIA ALT DATE: SSRIs") ; 
ods word close ;


* ITS - alternative date ;
ods word file="LIBNAME\mcbs_itsW_alt_19_ALL.docx";
title "ALL SUBJECTS WITH DEMENTIA (WEIGHTED) ALTERNATIVE DATE ";
%macro itse (rate,ttl) ;
title &ttl. ;
proc means data = tsw_pme_19_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after = 0 ; 
     run ;
proc means data = tsw_pme_19_alt n mean stderr  clm alpha=0.05 min max ; 
     var &rate. ; 
     where time_after >= 1 ; 
     run ;
%include 'LIBNAME\ITSA Macro.sas' ;
%itsa(model=sitsa, dataset=tsw_pme_19_alt , outcome=&rate.,  time=time,interrupt=19,lag=1) ;
%mend itse ;
%itse(rate_opi_all,  "SUBJECTS WITH DEMENTIA ALT DATE: Opioids, tramadol or buprenorphine") ;
%itse(rate_opioids,  "SUBJECTS WITH DEMENTIA ALT DATE: Routine opioids") ; 
%itse(rate_tramadol, "SUBJECTS WITH DEMENTIA ALT DATE: Tramadol") ;
%itse(rate_bupr,     "SUBJECTS WITH DEMENTIA ALT DATE: Burprenorphine") ;
%itse(rate_antic,    "SUBJECTS WITH DEMENTIA ALT DATE: Anticonvulsants") ;
%itse(rate_ssri,     "SUBJECTS WITH DEMENTIA ALT DATE: SSRIs") ; 
ods word close ;










/*************************************************************************************
*************************************************************************************
* Cohort summary by year  */
proc sort data = MCBS_dementia_all_pain  ; by baseid year ; run ;
data yearx (rename=(opioid_type_01=opioid_01 opioid_type_02=opioid_02
     opioid_type_03=opioid_03 opioid_type_04=opioid_04 opioid_type_05=opioid_05
     opioid_type_06=opioid_06 opioid_type_07=opioid_07 opioid_type_08=opioid_08
     opioid_type_09=opioid_09 opioid_type_10=opioid_10 opioid_type_11=opioid_11
     opi_tram_bupr=opi_tram_bupr0 opioid_any=opioid_any0 tramadol_any=tram_any0 
     bupr_any=bupr_any0 antic_any=antic_any0 ssri_any=ssri_any0 
     dod_any=dod_any0 hospice_any=hospice_any0 nh_fac_any=nh_any0 
     ipe_snf_any=ipe_snf_any0 ipe_snf_days=ipe_snf_days0 
     ipe_any=ipe_any0 snf_any=snf_any0 )) ; 
     if ipe_snf_days ne . & ipe_snf_days > 0 then ipe_snf_any = 1 ;
	    else ipe_snf_days = 0 ;
     set JP.MCBS_dementia_all_pain  ; * exclude carry overs ;
     run ;
%macro yrr (outf,year) ;
data yeary ; set yearx ; if year = &year. ; run ;
data &outf. ; set yeary ; 
     by baseid ;
	 retain opioid_num_01-opioid_num_11 opi_all_num opioid_num tramadol_num  
            bupr_num antic_num ssri_num 
            dod_any hospice_any nh_any  ipe_snf_any ipe_snf_days ipe_any snf_any ; 
     if first.baseid then do ;
        opioid_num_01 = 0 ; opioid_num_02 = 0 ; opioid_num_03 = 0 ; 
		opioid_num_04 = 0 ; opioid_num_05 = 0 ; opioid_num_06 = 0 ; 
		opioid_num_07 = 0 ; opioid_num_08 = 0 ; opioid_num_09 = 0 ; 
		opioid_num_10 = 0 ; opioid_num_11 = 0 ; opi_all_num   = 0 ;
		opioid_num    = 0 ; tramadol_num  = 0 ; bupr_num      = 0 ;
        antic_num     = 0 ; ssri_num      = 0 ; 
		dod_any       = 0 ; hospice_any   = 0 ; nh_any        = 0 ;
        ipe_snf_any   = 0 ; ipe_snf_days  = 0 ;  
        ipe_any       = 0 ; snf_any       = 0 ;  
        end ;
     opioid_num_01 + opioid_01    ; opioid_num_02 + opioid_02 ; 
     opioid_num_03 + opioid_03    ; opioid_num_04 + opioid_04 ; 
	 opioid_num_05 + opioid_05    ; opioid_num_06 + opioid_06 ; 
	 opioid_num_07 + opioid_07    ; opioid_num_08 + opioid_08 ; 
     opioid_num_09 + opioid_09    ; opioid_num_10 + opioid_10 ; 
	 opioid_num_11 + opioid_11    ; opi_all_num   + opi_tram_bupr0 ;
	 opioid_num    + opioid_any0  ; tramadol_num  + tram_any0 ;
     bupr_num      + bupr_any0    ; antic_num     + antic_any0 ; 
     ssri_num      + ssri_any0    ;
	 dod_any       + dod_any0     ; hospice_any   + hospice_any0  ;
     ipe_snf_any   + ipe_snf_any0 ; ipe_snf_days  + ipe_snf_days0 ;  
     ipe_any       + ipe_any0     ; snf_any       + snf_any0      ;
	 nh_any        + nh_any0      ;

     array pm (*) opioid_num_01-opioid_num_11 opi_all_num opioid_num   
                  tramadol_num bupr_num antic_num ssri_num ;
     array pn (*) opioid_any_01-opioid_any_11 opi_all_any opioid_any   
                  tramadol_any bupr_any antic_any ssri_any ;
     do i = 1 to DIM(pm) ;
	    pn(i) = pm(i) ;
		if pn(i) > 1 then pn(i) = 1 ;
		end ;
     array xx (*) dod_any hospice_any  ipe_snf_any ipe_any snf_any nh_any ;
     do i = 1 to DIM(xx) ;
		if xx(i) > 1 then xx(i) = 1 ;
	    end ;
     if ipe_snf_any = 0  then ipe_snf_days = . ;

	 all_opi_num_types = sum(of opioid_any_01-opioid_any_08,tramadol_any,bupr_any ) ; 
	 opioid_num_types  = sum(of opioid_any_01-opioid_any_08) ; 
	 antic_num_types   = sum(of opioid_any_10-opioid_any_11) ; 

	 label opi_all_any      = "Any opioid, tramadol, buprenorphine"
           opioid_any       = "Any routine opioid"
           tramadol_any     = "Any tramadol"
		   bupr_any         = "Any buprenorphine"
           antic_any        = "Any anticonvulsant"
		   SSRI_any         = "Any SSRI"
           opioid_num_types = "Num routine opiate types for subject/year"
		   antic_num_types  = "Num anticonvulsants for subject/year (max 2)"
           opioid_any_01    = "Codeine"
		   opioid_any_02    = "Fentanyl"
		   opioid_any_03    = "Hydrocodone"
		   opioid_any_04    = "Hydromorphone"
		   opioid_any_05    = "Morphine"
		   opioid_any_06    = "Oxycodone"
		   opioid_any_07    = "Oxymorphone"
		   opioid_any_08    = "Tapentadol"
		   opioid_any_09    = "Tramadol"
		   opioid_any_10    = "Gabapentin"
		   opioid_any_11    = "Pregabalin" ;

	 drop opioid_01-opioid_11 opi_tram_bupr0 opioid_any0 tram_any0 
          bupr_any0 ssri_any0 ipe_snf_any0 ipe_snf_days0 ipe_any0 snf_any0 i
          dod_any0 hospice_any0 ;
	 if last.baseid then output ;
     run ;     
%mend yrr ;
%yrr (op2010, 2010) ; %yrr (op2011, 2011) ; %yrr (op2012, 2012) ; 
%yrr (op2013, 2013) ; %yrr (op2015, 2015) ; %yrr (op2016, 2016) ;  
%yrr (op2017, 2017) ; %yrr (op2018, 2018) ; %yrr (op2019, 2019) ; 
%yrr (op2020, 2020) ; %yrr (op2021, 2021) ; %yrr (op2022, 2022) ; 
*** stack year-based data ;
data pme_year1 ; 
     set op2010 op2011 op2012 op2013 op2015 op2016 op2017 op2018 
         op2019 op2020 op2021 op2022 ;
     run ; 
proc sql ;
	 CREATE TABLE pme_year AS
	 SELECT c.*, p.*
	 FROM pme_year1 AS c
	 left JOIN mcbs_health_summary_1999_2022 AS p 
          ON c.baseid = p.baseid ;
     quit ;
proc sort data = pme_year ; by baseid year ; run ;
data MCBS_all_year ; set pme_year ; run ; 
* Weighted demos ;
proc surveyfreq data= MCBS_all_year ;
     tables (opi_all_any opioid_any tramadol_any bupr_any antic_any  ssri_any) 
            * year /col ; strata SUDSTRAT ; cluster SUDUNIT ; weight CS1YRWGT ; run ;
proc surveyfreq data= MCBS_all_year ;
     tables (dod_any hospice_any nh_any ipe_snf_any ipe_any snf_any) 
            * year /col ; strata SUDSTRAT ; cluster SUDUNIT ; weight CS1YRWGT ; run ;
proc surveymeans data = MCBS_all_year  mean median percentile=(25) percentile=(75) ; 
     domain year ; var age_combined  ; strata SUDSTRAT ; cluster SUDUNIT ; weight CS1YRWGT ; run ;
data temp ; set MCBS_all_year ;
     if race_combined_clean = 3 then race_cat_rodin_clean = 99 ;
	 run ;
proc surveyfreq data = temp ;
     tables (female_combined race_combined_clean race_cat_rodin_clean region_combined_clean
            housing_type poverty Mcaid_any MA_any diabetes_clean heart_disease_clean 
            lung_disease_clean stroke_clean cancer_clean ) 
            * year /col ; strata SUDSTRAT ; cluster SUDUNIT ; weight CS1YRWGT ; run ;


