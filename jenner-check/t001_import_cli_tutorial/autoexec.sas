/* cap input rows for the captured run */
options obs=100;

/* stand-in for the xlsx file read by proc import in the tutorial: a small weekly CLI table with a numeric column named data */
data work.cli_data;
    input week data;
    datalines;
30 2.1
31 3.4
32 4.9
33 5.0
34 6.8
35 9.9
36 10.0
37 12.5
38 .
39 8.2
40 4.4
41 15.1
;
run;
