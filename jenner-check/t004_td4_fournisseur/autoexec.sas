/* cap input rows for the captured run */
options obs=100;
/* small stand-in for sasuser.fournisseur (orders of 2013) */
data sasuser.fournisseur;
  input fournisseur $ reference $ date :date9. quantite prix;
  achat = quantite*prix;
  format date date9.;
  datalines;
Durand R01 05JAN2013 10 2.5
Durand R02 17JAN2013 4 8.0
Durand R01 03FEB2013 12 2.4
Martin R03 21FEB2013 7 5.5
Martin R02 09MAR2013 3 8.2
Martin R01 25MAR2013 15 2.6
Diop R03 11APR2013 9 5.4
Diop R02 28APR2013 6 7.9
Diop R01 14MAY2013 20 2.5
Sene R03 30MAY2013 5 5.6
Sene R02 12JUN2013 8 8.1
Sene R01 19JUN2013 11 2.7
Durand R03 02JUL2013 14 5.3
Martin R01 23JUL2013 13 2.5
Diop R02 08AUG2013 2 8.4
Sene R03 27AUG2013 16 5.5
;
run;
