proc print data=sashelp.GNP;
run;

proc sgplot data=sashelp.GNP;
 title "GNP dataset";
 series x=date y=gnp;
 	xaxis grid;
	yaxis grid;
run;