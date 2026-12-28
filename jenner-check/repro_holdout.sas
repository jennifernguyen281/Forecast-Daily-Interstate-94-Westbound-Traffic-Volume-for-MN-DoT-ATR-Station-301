/* Simulated daily traffic volume, 100 days, same variable names as the project.
   The last 15 days are meant to be held out, as in "Cyclical trend model in SAS.sas". */
data tsfinal;
  do t = 1 to 100;
    sum_traffic_volume = 50000 + 8000*sin(2*3.14159*t/7) + 3000*cos(2*3.14159*t/25)
                         + 150*t + 2500*sin(t*t);
    output;
  end;
  drop t;
run;

/* As written in the project: the holdout line assigns to sum_value_traffic */
data new_as_written;
  set tsfinal;
  TIME=_N_;
  IF TIME>85 THEN sum_value_traffic=.;
  COS1=COS(2*3.14159*TIME*1/85);  SIN1=SIN(2*3.14159*TIME*1/85);
  COS5=COS(2*3.14159*TIME*5/85);  SIN5=SIN(2*3.14159*TIME*5/85);
run;

/* Fixed: the holdout line assigns to sum_traffic_volume, the variable the model uses */
data new_fixed;
  set tsfinal;
  TIME=_N_;
  IF TIME>85 THEN sum_traffic_volume=.;
  COS1=COS(2*3.14159*TIME*1/85);  SIN1=SIN(2*3.14159*TIME*1/85);
  COS5=COS(2*3.14159*TIME*5/85);  SIN5=SIN(2*3.14159*TIME*5/85);
run;

title 'As written: holdout line assigns sum_value_traffic';
proc reg data=new_as_written;
  model sum_traffic_volume=TIME COS1 SIN1 COS5 SIN5;
  output out=results_as_written p=PRED;
run;
quit;

title 'Fixed: holdout line assigns sum_traffic_volume';
proc reg data=new_fixed;
  model sum_traffic_volume=TIME COS1 SIN1 COS5 SIN5;
  output out=results_fixed p=PRED;
run;
quit;
