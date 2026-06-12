/* Adapted from 20score_logistic.sas (agalecki-work/SASutils).
   Fitting a logistic regression model and scoring a held-out validation
   dataset with PROC LOGISTIC's SCORE statement.

   Reference (author's): https://www.listendata.com/2015/05/two-ways-to-score-validation-data-in.html

   The original uses sashelp.Bmt (the bone-marrow-transplant survival data:
   Group = ALL / AML-Low / AML-High, binary Status, survival time T). A
   BMT-shaped sample is defined inline here so the bundle runs standalone.
   The author's PROC LOGISTIC fit (CLASS Group; MODEL Status=Group with
   LACKFIT / CTABLE / PPROB=) and the SCORE-statement scoring step are
   unchanged. */

/* Training data (BMT-shaped: Group, survival time T, binary Status) */
data training;
  input Group $ T Status @@;
  id = _n_;
  datalines;
ALL 2081 0 ALL 1602 0 ALL 1496 0 ALL 1462 0 ALL 1433 0
ALL 1377 0 ALL 1330 0 ALL  996 1 ALL  226 1 ALL 1199 0
ALL 1111 0 ALL  530 1 ALL 1182 0 ALL 1167 0 ALL  418 1
ALL  383 1 ALL  276 1 ALL  104 1 ALL  609 1 ALL  172 1
AML-Low 2569 0 AML-Low 2506 0 AML-Low 2409 0 AML-Low 2218 0 AML-Low 1857 0
AML-Low 1829 0 AML-Low 1562 0 AML-Low 1470 0 AML-Low 1363 0 AML-Low 1030 1
AML-Low  860 0 AML-Low 1258 0 AML-Low 2246 0 AML-Low 1870 0 AML-Low 1799 0
AML-High 2640 0 AML-High 2430 0 AML-High 2252 0 AML-High  121 1 AML-High   86 1
AML-High  466 1 AML-High  192 1 AML-High  109 1 AML-High   55 1 AML-High    1 1
AML-High  107 1 AML-High  110 1 AML-High  332 1 AML-High  530 1 AML-High 1006 0
;
run;

proc contents data= training position;
run;

/* Hold out every 5th observation as a validation set */
data validation;
  set training;
  if mod(_n_,5) =1;
run;

/* Fit the model and score the validation data in one PROC step */
proc logistic data=training;
   class Group;
   model Status=Group / lackfit ctable pprob =0.5;
   score data = validation out = score3;
run;

title "score3 using `score` statement";
proc print data = score3;
run;
