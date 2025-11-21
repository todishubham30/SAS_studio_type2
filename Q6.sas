ods graphics on;
proc timeseries data=sashelp.GNP
outdecomp=assgn2.decomposed_data_GNP_additive
plots=(series decomp tc sc sa irregular);
id date interval=qtr;
var gnp;
DECOMP tc sc sa IRREGULAR / MODE=additive; 
Run;

ods graphics on;
proc timeseries data=sashelp.GNP
outdecomp=assgn2.decomposed_data_GNP_multi
plots=(series decomp tc sc sa irregular);
id date interval=qtr;
var gnp;
DECOMP tc sc sa IRREGULAR / MODE=multiplicative; 
Run;