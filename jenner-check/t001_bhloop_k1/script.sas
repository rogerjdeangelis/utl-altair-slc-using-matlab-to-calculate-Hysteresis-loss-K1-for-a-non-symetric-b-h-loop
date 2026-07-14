%let pgm=utl-altair-slc-using-matlab-to-calculate-Hysteresis-loss-K1-for-a-non-symetric-b-h-loop;

/*
   Hysteresis loss K1 for a non-symmetric B-H loop.

   The upstream program loads a 21-point B-H loop (the Simple_Ferrite
   material) and computes K1 = abs(trapz(H, B)) in Octave/MATLAB, the
   area enclosed by the loop via the trapezoidal rule.

   Here the same 21 (H,B) points are held in native SAS and K1 is
   evaluated with the trapezoidal rule directly, reproducing the
   published result: Hysteresis loss K1 = 299.21 J/m^3 per cycle.
*/

/* 1  Input B-H data: the same 21 points as bh_data.H / bh_data.B */
data bh_data;
  input H B;
datalines;
-1000 -0.4158
 -900 -0.3943
 -800 -0.3699
 -700 -0.3398
 -600 -0.3013
 -500 -0.2514
 -400 -0.1877
 -300 -0.1096
 -200 -0.0192
 -100  0.0773
    0  0.1700
  100  0.2627
  200  0.3852
  300  0.4756
  400  0.5377
  500  0.5674
  600  0.5823
  700  0.5937
  800  0.6031
  900  0.6103
 1000  0.6158
;
run;

/* 2  Trapezoidal integration: K1 = abs( sum (H[i+1]-H[i]) * (B[i]+B[i+1]) / 2 ) */
data _null_;
  set bh_data end=last nobs=n;
  retain area 0 hprev bprev;
  if _n_ > 1 then area + (H - hprev) * (bprev + B) / 2;
  hprev = H;
  bprev = B;
  if last then do;
    K1 = abs(area);
    put "Number of B-H points: " n;
    put "Hysteresis loss K1 = " K1 8.5 " J/m^3 per cycle";
    call symputx('n_points', n);
    call symputx('k1', put(K1, 8.5));
  end;
run;

/* 3  Tabulate the loop and the result */
title "Non-symmetric B-H loop (Simple_Ferrite) - &n_points points";
title2 "Hysteresis loss K1 = &k1 J/m^3 per cycle";
proc print data=bh_data noobs;
  var H B;
run;
title; title2;
