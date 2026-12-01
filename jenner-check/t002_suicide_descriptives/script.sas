/* read mortality data */
/* PROC IMPORT replaced by work.deaths created in autoexec.sas */

/* view mortality data */
PROC PRINT data=work.deaths;
run;

/* subset mortality data to suicide only */
/* variable name is cdc_mannerofdeath_desc */
DATA work.suicide;
    SET work.deaths;
    IF (CDC_MANNEROFDEATH_DESC = "SUICIDE") THEN OUTPUT;
RUN;

/* descriptive statistics of decedent_years */
PROC MEANS data = work.suicide n min max mean median;
    var DECEDENT_YEARS;
RUN;

/* boxplot */
PROC BOXPLOT data = work.suicide;
    plot DECEDENT_YEARS*DEATH_BOOK_YEAR;
RUN;

/* histogram */
PROC SGPLOT data = work.suicide;
    histogram DECEDENT_YEARS;
RUN;
