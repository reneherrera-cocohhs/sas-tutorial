/* cap input rows for the captured run */
options obs=100;

/* stand-in for the deaths CSV that proc import reads in the original: same column names, a few made-up rows */
data work.deaths;
    length CDC_MANNEROFDEATH_DESC $12;
    input CDC_MANNEROFDEATH_DESC $ DECEDENT_YEARS DEATH_BOOK_YEAR;
    datalines;
SUICIDE 19 2021
SUICIDE 24 2021
SUICIDE 25 2021
SUICIDE 33 2021
SUICIDE 44 2021
SUICIDE 47 2021
SUICIDE 52 2021
SUICIDE 61 2021
SUICIDE 65 2021
SUICIDE 71 2021
SUICIDE 38 2021
SUICIDE 29 2021
NATURAL 80 2021
ACCIDENT 35 2021
HOMICIDE 27 2021
;
run;
