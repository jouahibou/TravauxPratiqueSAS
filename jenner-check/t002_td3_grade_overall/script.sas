* Création de la table Grade;
DATA Grade;
INPUT test1 test2 test3 test4 test_final;
cards ;
12 11 14 16 15
10 15 17 19 16
19 18 17 16 17
20 19 13 12 20
;
RUN;
* Calcul de la moyenne Overall;
DATA Final;
SET Grade;
Overall= round((test1 + test2 + test3 + test4 + 2*test_final)/6);
RUN;

