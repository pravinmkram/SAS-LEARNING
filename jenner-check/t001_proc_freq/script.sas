data raw; 
   input region $ state $ month monyy5. 
         sales expenses revenue; 
   format month monyy5.; 
   cards; 
Eastern  VA FEB78  10  7800 15500 
Southern FL MAR78   9  9800 13500 
Southern GA JAN78   5  2000  8000 
Northern MA MAR78   3  1500  1000 
Southern FL FEB78  10  8500 11000 
Northern NY MAR78   5  6000  5000 
Eastern  VA MAR78  11  8200 16600 
Plains   NM MAR78   2  1350   500 
Southern FL JAN78  10  8000 10000 
Northern NY FEB78   4  3000  4000 
Southern GA FEB78   7  1200  6000 
; 
run; 


proc sort data=raw out=raw2;
by region state;
run;

/*It will print all variables frequecny in i/p dataset*/
proc freq data=raw;
run;

proc freq data=raw;
tables region;
title "It's print only region count";
run;

proc freq data=raw;
tables state;
title "It's print only state count";
run;

proc freq data=raw;
tables region state;
title "It's print region & state count";
run;

proc freq data=raw;
tables region state region*state;
title "It's print region & state count";
run;

proc freq data=raw;
tables region state region*state/out=freq_1;
run;

proc freq data=raw;
tables region state region*state/out=freq_1;
weight expenses;
run;

/*IT will calculate the frequency based on revenue*/
proc freq data=raw;
tables region state region*state/out=freq_2;
weight revenue;/*we need to mention numeric variables here*/
run;

/*IT will calculate the frequency based on revenue*/
proc sort data=raw out=raw3;
by region;
run;

proc freq data=raw3;
tables state/out=freq_1;
weight expenses;
run;

proc freq data=raw3 page;
by region;
tables state/out=freq_1;
weight expenses;
run;

