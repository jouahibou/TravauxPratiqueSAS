/* cap input rows for the captured run */
options obs=100;
libname SAS "./";
/* small stand-in for the table that proc import builds from IMC.xls */
data SAS.base;
  input ID sexe $ an mois poids taille zep $;
  datalines;
1 F 4 3 13.2 95 O
2 G 5 7 15.1 104 N
3 F 3 11 12.8 92 O
4 G 4 1 13.9 98 O
5 F 5 5 16.0 105 N
6 G 3 9 12.5 91 O
7 F 4 8 13.5 96 N
8 G 5 2 14.8 102 O
;
run;
