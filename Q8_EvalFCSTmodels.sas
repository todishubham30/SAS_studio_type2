*Compare EXP SMOOTHING models;

data assgn2.HOLT;
	set assgn2.outfor_HOLT;
	method ="HOLT               ";
	if _N_ ge 123 then OUTPUT;
run;
	
data assgn2.WINTERS_ADDITIVE;
	set assgn2.outfor__WINTERS_ADDITIVE;
	method="WINTERS_ADDITIVE";
	if _N_ ge 123 then OUTPUT;
run;
	
data assgn2.WINTERS_MULTIPLICATIVE;
	set assgn2.outfor__WINTERS_MULTIPLICATIVE;
	method="WINTERS_MULTIPLICATIVE";
	if _N_ ge 123 then OUTPUT;
run;
	
data assgn2.errors;
	set 
	assgn2.HOLT 
	assgn2.WINTERS_ADDITIVE
	assgn2.WINTERS_MULTIPLICATIVE;

	abs_error = abs(error);
	squared_error = error**2;
	percentage_error = 100*error/actual;
	abs_percentage_error = abs(percentage_error);
run;

proc means data=assgn2.errors;
	var 
		abs_error
		squared_error
		abs_percentage_error;
	class method;
	output out=assgn2.errors_out  mean = /autoname;
run;

data assgn2.evaluation;
	set assgn2.errors_out;
	
	MAD=abs_error_mean;
	MAPE=abs_percentage_error_mean;
	RMSE=sqrt(squared_error_mean);
run;

proc print data=assgn2.evaluation;
run;